#!/usr/bin/env python3
"""Portable fail-closed tests; no Docker or network is used."""
import json
import importlib
from pathlib import Path
import sys
import unittest
from unittest.mock import patch
import test_historical_gemini_database as runner
from initial_atomic_admission_test_support import Qualification


class Clock:
    def __init__(self):
        self.before = dict(definition="production pg_catalog.clock_timestamp()", owner=10,
                           acl=["postgres=X/postgres"], config=["search_path="], security=False,
                           volatility="v", parallel="u", leakproof=False)
        self.state = self.before.copy()
        self.events = []
        self.install_error = False
        self.restore_error = False
        self.live = "t"

    def execute(self, sql):
        self.events.append(sql)
        if sql == runner.SNAPSHOT:
            return json.dumps(self.state)
        if sql == runner.HISTORICAL_CLOCK:
            self.state["definition"] = sql
            if self.install_error:
                raise RuntimeError("lost install reply")
            return ""
        if sql == self.before["definition"]:
            self.state = self.before.copy()
            if self.restore_error:
                self.state["acl"] = []
            return ""
        if sql == runner.VERIFY_CLOCK:
            return self.live
        raise AssertionError("unexpected statement")


class HistoricalDatabaseTests(unittest.TestCase):
    def test_success_restores_definition_and_all_privileges(self):
        clock = Clock()
        def tests():
            self.assertEqual(clock.state["definition"], runner.HISTORICAL_CLOCK)
            return 0
        self.assertEqual(runner.with_historical_clock(clock.execute, tests), 0)
        self.assertEqual(clock.state, clock.before)
        self.assertEqual(clock.events[-1], runner.VERIFY_CLOCK)

    def test_failed_suite_returns_failure_after_restoration(self):
        clock = Clock()
        self.assertEqual(runner.with_historical_clock(clock.execute, lambda: 1), 1)
        self.assertEqual(clock.state, clock.before)

    def test_exception_and_interrupt_restore(self):
        for error in (RuntimeError("test"), KeyboardInterrupt()):
            clock = Clock()
            def fail():
                raise error
            with self.assertRaises(type(error)):
                runner.with_historical_clock(clock.execute, fail)
            self.assertEqual(clock.state, clock.before)

    def test_uncertain_install_restores_and_never_tests(self):
        clock = Clock()
        clock.install_error = True
        with self.assertRaises(RuntimeError):
            runner.with_historical_clock(clock.execute, lambda: self.fail("suite ran"))
        self.assertEqual(clock.state, clock.before)

    def test_invalid_preimage_never_installs(self):
        clock = Clock()
        clock.state["definition"] = "unknown"
        with self.assertRaises(RuntimeError):
            runner.with_historical_clock(clock.execute, lambda: self.fail("suite ran"))
        self.assertEqual(clock.events, [runner.SNAPSHOT])

    def test_restore_drift_and_live_cutoff_failure_fail_closed(self):
        for drift in (True, False):
            clock = Clock()
            clock.restore_error = drift
            clock.live = "f"
            with self.assertRaises(RuntimeError):
                runner.with_historical_clock(clock.execute, lambda: 0)

    def test_only_distinct_loopback_postgres_endpoint_allowed(self):
        for host in ("localhost", "127.0.0.1", "[::1]"):
            self.assertEqual(runner.normal_port("postgresql://" + host + ":54322/postgres"), 54322)
        for url in ("https://localhost/postgres", "postgresql://remote:54322/postgres",
                    "postgresql://localhost:55442/postgres", "postgresql://localhost:0/postgres",
                    "postgresql://localhost/postgres?host=remote", "postgresql://localhost/other",
                    "postgresql://localhost:65536/postgres", "not a URL"):
            with self.subTest(url=url), self.assertRaises(RuntimeError):
                runner.normal_port(url)

    def test_container_identity_requires_name_running_port_and_immutable_id(self):
        valid = dict(Name="/supabase_db_test", Id="a" * 64, State={"Running": True},
                     HostConfig={"PortBindings": {"5432/tcp": [{"HostPort": "54322"}]}})
        for key, value in ((None, None), ("Name", "/other"), ("Id", "short"),
                           ("State", {"Running": False}), ("HostConfig", {})):
            data = valid.copy()
            if key:
                data[key] = value
            with patch.object(runner.subprocess, "check_output", return_value=json.dumps([data])):
                if key:
                    with self.assertRaises(RuntimeError):
                        runner.container_identity("supabase_db_test", 54322, {})
                else:
                    self.assertEqual(runner.container_identity("supabase_db_test", 54322, {}), "a" * 64)

    def test_identity_drift_prevents_cleanup_and_retains_workdir(self):
        with patch.object(runner, "container_identity", return_value="b" * 64), \
                patch.object(runner.subprocess, "run") as run, patch.object(runner.shutil, "rmtree") as remove:
            with self.assertRaises(RuntimeError):
                runner.cleanup(Path("/synthetic"), "supabase_db_test", "a" * 64, {})
            run.assert_not_called()
            remove.assert_not_called()

    def test_unproven_ownership_never_stops_or_removes(self):
        with patch.object(runner, "container_identity") as identity, \
                patch.object(runner.subprocess, "run") as run, patch.object(runner.shutil, "rmtree") as remove:
            with self.assertRaises(RuntimeError):
                runner.cleanup(Path("/synthetic"), "supabase_db_test", None, {})
            identity.assert_not_called()
            run.assert_not_called()
            remove.assert_not_called()

    def test_cleanup_failure_retains_workdir(self):
        with patch.object(runner, "container_identity", return_value="a" * 64), \
                patch.object(runner.subprocess, "run") as run, patch.object(runner.shutil, "rmtree") as remove:
            run.return_value.returncode = 1
            with self.assertRaises(RuntimeError):
                runner.cleanup(Path("/synthetic"), "supabase_db_test", "a" * 64, {})
            remove.assert_not_called()

    def test_c1_fixture_extraction_cannot_commit_the_catalog_clock(self):
        prefix, _, _ = Qualification.fixture_prefix()
        self.assertNotIn("CREATE OR REPLACE FUNCTION internal.gemini_dispatch_open", prefix)

    def test_c1_records_verified_restoration_before_finish(self):
        qualification = object.__new__(Qualification)
        qualification.record = {}
        qualification.save = lambda: None
        clock = Clock()
        qualification.execute = lambda label, sql: clock.execute(sql)
        qualification.run_historical_cases(lambda: self.assertEqual(clock.state["definition"], runner.HISTORICAL_CLOCK))
        self.assertTrue(qualification.record["historical_clock_restored"])
        self.assertEqual(clock.state, clock.before)

    def test_c1_failure_never_claims_restored_success(self):
        qualification = object.__new__(Qualification)
        qualification.record = {}
        qualification.save = lambda: None
        clock = Clock()
        qualification.execute = lambda label, sql: clock.execute(sql)
        def fail():
            raise RuntimeError("synthetic")
        with self.assertRaises(RuntimeError):
            qualification.run_historical_cases(fail)
        self.assertFalse(qualification.record["historical_clock_restored"])
        self.assertEqual(clock.state, clock.before)
        with self.assertRaises(ValueError):
            qualification.finish()

    def test_clock_preserves_real_predicate_and_full_inventory(self):
        self.assertIn("internal.gemini_dispatch_open_at(p_model,p_revision", runner.HISTORICAL_CLOCK)
        self.assertNotIn("RETURN TRUE", runner.HISTORICAL_CLOCK.upper())
        source = Path(runner.__file__).read_text()
        self.assertIn('["deno", "task", "--config", "services/supabase/functions/deno.json", "test"]', source)
        self.assertNotIn('"--filter"', source)
        self.assertNotIn('"--ignore"', source)
        self.assertIn('"--parallel" not in config["tasks"]["test"]', source)


    def test_every_fixed_handoff_entry_restores_clock_before_success(self):
        from run_initial_media_handoff_qualification import SUITES
        for name, (script, extra) in SUITES.items():
            with self.subTest(suite=name):
                suite = importlib.import_module(Path(script).stem)
                events = []
                class OwnedQualification:
                    def __init__(self, *args): self.record = {'source_manifest': {}}
                    def digest(self, path): return 'a' * 64
                    def save(self): pass
                    def run_historical_cases(self, run):
                        events.append('historical'); run(); events.append('restored')
                    def finish(self):
                        self_test.assertEqual(events, ['historical', 'cases', 'restored'])
                        events.append('finished')
                self_test = self
                qualification = 'ResourceQualification' if hasattr(suite, 'ResourceQualification') else 'Qualification'
                argv = [script, '--container', 'supabase_db_synthetic', '--evidence-directory', '/synthetic',
                        '--replay-manifest', '/synthetic/replay.json', *extra]
                with patch.object(suite, qualification, OwnedQualification), \
                        patch.object(suite, 'cases', side_effect=lambda *args: events.append('cases')), \
                        patch.object(sys, 'argv', argv):
                    suite.main()
                self.assertEqual(events, ['historical', 'cases', 'restored', 'finished'])


if __name__ == "__main__":
    unittest.main()
