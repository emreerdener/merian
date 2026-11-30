#!/usr/bin/env python3
"""Run the complete function suite with a separate owned historical database."""

import argparse
import json
import os
from pathlib import Path
import re
import shutil
import socket
import subprocess
import tempfile
from urllib.parse import urlparse

from run_recovery_catalogs import local_environment

ROOT = Path(__file__).resolve().parents[3]
PORT = 55442
SIGNATURE = "internal.gemini_dispatch_open(text,bigint)"
SNAPSHOT = """SELECT jsonb_build_object('definition',pg_get_functiondef(p.oid),
 'owner',p.proowner,'acl',p.proacl,'config',p.proconfig,'security',p.prosecdef,
 'volatility',p.provolatile,'parallel',p.proparallel,'leakproof',p.proleakproof)
 FROM pg_proc p WHERE p.oid='internal.gemini_dispatch_open(text,bigint)'::regprocedure;"""
HISTORICAL_CLOCK = """CREATE OR REPLACE FUNCTION internal.gemini_dispatch_open(p_model TEXT,p_revision BIGINT)
 RETURNS BOOLEAN LANGUAGE SQL VOLATILE SET search_path='' AS $$
 SELECT internal.gemini_dispatch_open_at(p_model,p_revision,TIMESTAMPTZ '2026-11-29 23:59:59.999+00');
$$;"""
VERIFY_CLOCK = """SELECT position('pg_catalog.clock_timestamp()' in
 pg_get_functiondef('internal.gemini_dispatch_open(text,bigint)'::regprocedure))>0
 AND internal.gemini_dispatch_open_at('gemini-2.5-flash',0,'2026-11-29 23:59:59.999+00')
 AND NOT internal.gemini_dispatch_open_at('gemini-2.5-flash',0,'2026-11-30 00:00:00+00')
 AND (clock_timestamp()<'2026-11-30 00:00:00+00' OR NOT internal.gemini_dispatch_open('gemini-2.5-flash',0));"""


def require(value, message):
    if not value:
        raise RuntimeError(message)


def normal_port(value):
    try:
        parsed = urlparse(value)
        port = 5432 if parsed.port is None else parsed.port
        require(parsed.scheme in ("postgres", "postgresql")
                and parsed.hostname in ("localhost", "127.0.0.1", "::1")
                and parsed.path == "/postgres" and not parsed.query and not parsed.fragment
                and 0 < port <= 65535 and port != PORT, "Distinct disposable loopback databases required")
        return port
    except (ValueError, TypeError):
        raise RuntimeError("Distinct disposable loopback databases required") from None


def container_identity(name, port, environment):
    require(re.fullmatch(r"supabase_db_[A-Za-z0-9_-]+", name), "Named disposable container required")
    values = json.loads(subprocess.check_output(["docker", "inspect", name], env=environment, text=True, timeout=10))
    require(len(values) == 1, "One disposable container required")
    info = values[0]
    bindings = info.get("HostConfig", {}).get("PortBindings", {}).get("5432/tcp") or []
    require(info.get("Name") == "/" + name and info.get("State", {}).get("Running") is True
            and bindings and all(p.get("HostPort") == str(port) for p in bindings),
            "Disposable container endpoint mismatch")
    identifier = info.get("Id", "")
    require(re.fullmatch(r"[a-f0-9]{64}", identifier), "Immutable container identity required")
    return identifier


def query(identifier, environment, sql):
    result = subprocess.run(["docker", "exec", "-i", identifier, "psql", "-X", "-qAt", "-U", "postgres",
                             "-d", "postgres", "-v", "ON_ERROR_STOP=1"],
                            input="SET statement_timeout='10s'; SET lock_timeout='5s'; " + sql,
                            env=environment, text=True, capture_output=True, timeout=20)
    require(result.returncode == 0, "Owned historical database query failed")
    return result.stdout.strip()


def with_historical_clock(execute, run_tests):
    before = json.loads(execute(SNAPSHOT))
    require("pg_catalog.clock_timestamp()" in before["definition"], "Production clock preimage required")
    try:
        execute(HISTORICAL_CLOCK)
        return run_tests()
    finally:
        execute(before["definition"])
        require(json.loads(execute(SNAPSHOT)) == before, "Clock definition or privileges were not restored")
        require(execute(VERIFY_CLOCK) == "t", "Live cutoff was not restored")
        print("Historical database clock and privileges restored; live cutoff verified.", flush=True)


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--normal-container", required=True)
    args = parser.parse_args()
    os.chdir(ROOT)
    environment = local_environment()
    ordinary = environment.get("SUPABASE_DB_TEST_URL")
    require(bool(ordinary), "Ordinary disposable database required")
    ordinary_port = normal_port(ordinary)
    ordinary_id = container_identity(args.normal_container, ordinary_port, environment)
    ordinary_before = query(ordinary_id, environment, SNAPSHOT)
    require("clock_timestamp()" in json.loads(ordinary_before)["definition"]
            and query(ordinary_id, environment, VERIFY_CLOCK) == "t", "Ordinary database must enforce live cutoff")
    config = json.loads((ROOT / "services/supabase/functions/deno.json").read_text())
    require("--parallel" not in config["tasks"]["test"], "Historical modules require serial module execution")
    subprocess.run(["bash", "services/supabase/scripts/require_supabase_cli_version.sh"], env=environment, check=True)
    with socket.socket() as probe:
        probe.bind(("127.0.0.1", PORT))
    workdir = Path(tempfile.mkdtemp(prefix="merian-historical-gemini-"))
    project = workdir.name
    name = "supabase_db_" + project
    identifier = None
    environment["SUPABASE_AUTH_EXTERNAL_APPLE_SECRET"] = "ci-schema-validation-placeholder"
    try:
        (workdir / "supabase").mkdir()
        config_text = (ROOT / "services/supabase/config.toml").read_text()
        config_text, count = re.subn(r'^project_id = .*$', 'project_id = "' + project + '"', config_text, flags=re.M)
        require(count == 1, "Single generated project identity required")
        (workdir / "supabase/config.toml").write_text(config_text.replace("5432", "5544"))
        shutil.copytree(ROOT / "services/supabase/migrations", workdir / "supabase/migrations")
        subprocess.run(["supabase", "--workdir", str(workdir), "db", "start"], env=environment, check=True)
        identifier = container_identity(name, PORT, environment)
        require(identifier != ordinary_id, "Historical database must be separate")
        environment["SUPABASE_HISTORICAL_DB_TEST_URL"] = "postgresql://postgres:postgres@127.0.0.1:55442/postgres"
        result = with_historical_clock(
            lambda sql: query(identifier, environment, sql),
            lambda: subprocess.run(["deno", "task", "--config", "services/supabase/functions/deno.json", "test"], env=environment).returncode)
        require(result == 0, "Complete function suite failed")
    finally:
        # Check the live database even when setup or the complete suite fails.
        try:
            require(container_identity(args.normal_container, ordinary_port, environment) == ordinary_id
                    and query(ordinary_id, environment, SNAPSHOT) == ordinary_before
                    and query(ordinary_id, environment, VERIFY_CLOCK) == "t",
                    "Ordinary database clock or identity changed")
        finally:
            cleanup(workdir, name, identifier, environment)


def cleanup(workdir, name, identifier, environment):
    require(identifier is not None, "Container ownership unproven; retain workdir for inspection")
    require(container_identity(name, PORT, environment) == identifier, "Owned container changed before cleanup")
    stopped = subprocess.run(["supabase", "--workdir", str(workdir), "stop", "--no-backup"], env=environment)
    require(stopped.returncode == 0, "Owned historical database cleanup failed; workdir retained")
    shutil.rmtree(workdir)


if __name__ == "__main__":
    try:
        main()
    except (RuntimeError, ValueError, OSError, KeyError, subprocess.SubprocessError) as error:
        # Never emit a connection URL, credentials, query output, or provider body.
        print("Historical database suite failed: " + type(error).__name__)
        raise SystemExit(1) from None
