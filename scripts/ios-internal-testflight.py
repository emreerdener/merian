#!/usr/bin/env python3
"""Verify reviewed, internal-only test reuse. Never qualify public production."""
import argparse
import hashlib
import importlib.util
import json
import os
from pathlib import Path
import re
import subprocess
import tempfile
import zipfile

spec = importlib.util.spec_from_file_location("recovery", Path(__file__).with_name("ios-evidence-recovery.py"))
r = importlib.util.module_from_spec(spec)
spec.loader.exec_module(r)
s, require = r.shards, r.require
REPO = "emreerdener/merian"
POLICY = "scripts/config/ios-internal-testflight.json"
ORIGINAL = "42fa2cdd50586ea04ee846f01f9185168b3d256b"
REPAIR = "8f41654dd850923de8c656354cecacde8c7608ea"
CAPTURE = "apps/ios/MerianTests/Core/Data/SharedMediaStorage/CaptureForegroundPriorityTests.swift"
# One protected main transition. The immutable fix includes the already
# reviewed startup workflow and the bounded simulator fixture changes.
TIMEOUT_BASE = "a4fe256ffab1e9038fcca29af7dc1e28a4f6e808"
TIMEOUT_FIX = "ac25cf69dd6c0cc2cee7d02473c9505bd260dfa8"
TIMEOUT_TESTS = {
    CAPTURE,
    "apps/ios/MerianTests/Features/Capture/Submission/CaptureInitialJournalPreparationTests.swift",
    "apps/ios/MerianTests/Features/Capture/Scan/CaptureScanVideoPreparationTests.swift",
}
TIMEOUT_CONTROLS = {
    POLICY, ".github/workflows/ios-build-and-test.yml",
    "scripts/ios-internal-testflight.py", "scripts/test-ios-internal-testflight.py",
    "scripts/test-ios-unit-shard-workflow.py", "docs/development-guides/08-testing-strategy.md",
    "docs/development-guides/14-ios-release-versioning.md",
}
# Only the first reviewed rollout can introduce these controls. Never exempt
# entire directories or let a future policy name additional non-test inputs.
BOOTSTRAP = {
    POLICY,
    ".github/workflows/ios-build-and-test.yml", ".github/workflows/ios-project-guardrails.yml",
    "Makefile", "scripts/ios-internal-testflight.py", "scripts/test-ios-internal-testflight.py",
    "scripts/ci-detect-ios-build-source-changes.sh", "scripts/ci-detect-startup-safety-source-changes.sh",
    "scripts/test-ci-detect-ios-build-source-changes.sh", "scripts/test-ci-detect-startup-safety-source-changes.sh",
    "scripts/test-ios-build-and-test-workflow.sh", "scripts/test-ios-unit-shard-workflow.py",
    "docs/development-guides/08-testing-strategy.md", "docs/development-guides/14-ios-release-versioning.md",
    "docs/release-evidence/README.md", "skills/merian-release/references/authorized-release.md",
}
SHA = re.compile("[0-9a-f]{40}")


def hash_json(value):
    return hashlib.sha256(r.json_bytes(value)).hexdigest()


def git(*args):
    return r.git(*args).decode().strip()


def changed(base, head):
    # Read raw tree objects, including modes. No path filters, rename inference,
    # textconv, external diff, abbreviated object names or working copy fallback.
    data = r.git("diff-tree", "-r", "-z", "--raw", "--no-commit-id", "--no-renames",
                 "--no-abbrev", base, head).split(b"\0")
    require(data.pop() == b"" and len(data) % 2 == 0, "Invalid Git tree delta")
    result = {}
    for header, path in zip(data[::2], data[1::2]):
        old, new, before, after, kind = header.decode().lstrip(":").split()
        result[path.decode()] = (old, new, before, after, kind)
    return result


def approval(event):
    """Opt-in requires an isolated final metadata commit on a direct main push."""
    if (os.environ.get("GITHUB_EVENT_NAME") != "push" or os.environ.get("GITHUB_REF") != "refs/heads/main"
            or os.environ.get("GITHUB_REF_PROTECTED") != "true"):
        return None
    head = os.environ["GITHUB_SHA"]
    require(os.environ["GITHUB_REPOSITORY"] == REPO and git("rev-parse", "HEAD") == head, "Foreign checkout")
    if (event.get("forced") is not False or event.get("deleted") is not False
            or event.get("after") != head or event.get("ref") != "refs/heads/main"):
        return None
    parents = git("show", "-s", "--format=%P", head).split()
    if len(parents) != 1 or not (r.ROOT / POLICY).exists():
        return None
    delta = changed(parents[0], head)
    if set(delta) != {POLICY} or delta[POLICY][:2] != ("100644", "100644"):
        return None
    successor = event.get("before") == TIMEOUT_BASE and git("show", "-s", "--format=%P", parents[0]) == TIMEOUT_FIX
    raw = r.git("show", head + ":" + POLICY)
    require(len(raw) <= 32768, "Oversized review manifest")
    policy = json.loads(raw, object_pairs_hook=s.unique_object)
    require(set(policy) == {"purpose", "origin_sha", "origin_run", "reviewed_sha", "changes", "arguments"}
            and policy["purpose"] == "internal-testflight" and policy["reviewed_sha"] == parents[0]
            and type(policy["origin_run"]) is int and policy["origin_run"] > 0
            and SHA.fullmatch(policy["origin_sha"])
            and (policy["origin_sha"] == ORIGINAL if successor else event["before"] == policy["origin_sha"]),
            "Not the reviewed main transition")
    prior = r.git("show", parents[0] + ":" + POLICY)
    require(len(prior) <= 32768 and json.loads(prior, object_pairs_hook=s.unique_object) ==
            {k: v for k, v in policy.items() if k != "reviewed_sha"}, "Final commit changed reviewed classification")
    check_delta(policy, successor=successor)
    return policy


def check_delta(policy, *, successor=False):
    base, reviewed = policy["origin_sha"], policy["reviewed_sha"]
    require(SHA.fullmatch(base) and SHA.fullmatch(reviewed), "Invalid review identity")
    git("merge-base", "--is-ancestor", base, reviewed)
    if successor:
        require(base == ORIGINAL and policy["origin_run"] == 49038589568 and
                git("show", "-s", "--format=%P", reviewed) == TIMEOUT_FIX, "Wrong timeout repair origin")
        # The exact commit fixes the entire tree, including both Debug hooks.
        # The review commit may change only these control files, never app code.
        controls = changed(TIMEOUT_FIX, reviewed)
        require(set(controls) == TIMEOUT_CONTROLS and all(
            v[:2] == ("100644", "100644") and v[4] == "M" for v in controls.values()),
            "Unexpected timeout review delta")
        files = changed(base, TIMEOUT_FIX)
        delta = {path: files[path] for path in TIMEOUT_TESTS}
    elif base == ORIGINAL and git("show", "-s", "--format=%P", reviewed) == REPAIR:
        require(policy["origin_run"] == 49038589568, "Unexpected recovery origin")
        controls = changed(REPAIR, reviewed)
        require(set(controls) == BOOTSTRAP and all(v[1] == "100644" and v[4] in ("M", "A")
                                                    for v in controls.values()), "Unreviewed rollout change")
        # REPAIR pins the exact startup readiness step, contract and guide.
        delta = changed(base, REPAIR)
        require(set(delta) == {CAPTURE, ".github/workflows/ios-startup-safety.yml",
                               "scripts/test-ios-build-and-test-workflow.sh",
                               "docs/development-guides/08-testing-strategy.md"}, "Wrong recovery delta")
        delta = {CAPTURE: delta[CAPTURE]}
    else:
        delta = changed(base, reviewed)
        if POLICY in delta:
            require(delta.pop(POLICY)[1] == "100644", "Invalid policy object")
    require(delta and set(policy["changes"]) == set(delta), "Incomplete change classification")
    for path, (old, new, before, after, kind) in delta.items():
        entry = policy["changes"][path]
        require(old == new == "100644" and kind == "M" and before != after
                and re.fullmatch(r"apps/ios/(MerianTests|TestSupport)/[A-Za-z0-9_+./-]+\.swift", path)
                and set(entry) == {"before", "after", "suites"} and entry["before"] == before
                and entry["after"] == after, "Unreviewed file, type, mode or blob")
        suites = entry["suites"]
        require(isinstance(suites, list) and suites and sorted(set(suites)) == suites
                and all(re.fullmatch(r"merianTests/[A-Za-z0-9_]+", x) for x in suites),
                "Missing or ambiguous suite owners")
        if Path(path).stem.endswith("Tests"):
            require("merianTests/" + Path(path).stem in suites, "Missing primary suite")
    require(isinstance(policy["arguments"], dict) and all(type(n) is int and n > 0
            for n in policy["arguments"].values()), "Unknown argument coverage")


def impacted(policy, plan):
    owners = {x for entry in policy["changes"].values() for x in entry["suites"]}
    methods = {m for shard in plan["shards"] for m in shard["methods"] if s.suite(m) in owners}
    require({s.suite(m) for m in methods} == owners, "Owner absent from ordinary inventory")
    require({m for m in methods if ":" in m} == set(policy["arguments"]), "Missing parameter case inventory")
    return {item["index"] for item in plan["shards"] if owners.intersection(item["suites"])}


def shape(plan):
    return hash_json({k: plan[k] for k in ("toolchain", "configuration", "runtime", "target", "inventory",
                                           "empty_support_suites", "separate_integrations", "shards")})


def artifact_metadata(item, run, sha):
    require(item["workflow_run"]["id"] == run and item["workflow_run"]["head_sha"] == sha
            and item["expired"] is False and type(item["id"]) is int and item["id"] > 0
            and re.fullmatch("sha256:[0-9a-f]{64}", item["digest"])
            and type(item["size_in_bytes"]) is int and item["size_in_bytes"] > 0, "Foreign or expired artifact")
    return {k: item[k] for k in ("id", "digest", "name", "size_in_bytes")}


def extract(client, meta, destination):
    raw = client.bytes(f"/actions/artifacts/{meta['id']}/zip")
    require(len(raw) == meta["size_in_bytes"] and "sha256:" + r.sha256(raw) == meta["digest"],
            "Original Actions artifact digest changed")
    r.safe_unzip(raw, destination)


def origin(policy, client, root, *, preview=False):
    """Recompute the original executions under their actual build identities."""
    run_id, sha = policy["origin_run"], policy["origin_sha"]
    url = f"/actions/runs/{run_id}"
    run = client.json(url)
    if not preview and run["status"] != "completed":
        raise RuntimeError("Let the source run finish before submitting the internal candidate")
    require(run["id"] == run_id and run["head_sha"] == sha and run["head_branch"] == "main"
            and run["path"] == ".github/workflows/ios-build-and-test.yml"
            and run["event"] in ("push", "workflow_dispatch") and run["run_attempt"] == 1
            and (preview or (run["status"] == "completed" and run["conclusion"] in ("success", "failure"))),
            "Require completed first-attempt main origin")
    jobs = client.listing(url + "/attempts/1/jobs", "jobs")["jobs"]
    require(len({j["name"] for j in jobs}) == len(jobs) and all(
        j["head_sha"] == sha and j["run_id"] == run_id and j["run_attempt"] == 1 for j in jobs), "Bad job origin")
    by_job = {j["name"]: j for j in jobs}
    builder = by_job["Compile and inventory iOS unit tests"]
    require(builder["status"] == "completed" and builder["conclusion"] == "success", "Original build failed")
    files = client.listing(url + "/artifacts", "artifacts")["artifacts"]
    by_name = {a["name"]: a for a in files}
    require(len(by_name) == len(files) == len({a["id"] for a in files}), "Ambiguous origin artifacts")
    roles = {k: artifact_metadata(by_name[f"ios-unit-{k}-{run_id}-attempt-1"], run_id, sha)
             for k in ("plan", "products", "requalification")}
    extract(client, roles["plan"], root / "plan")
    path = root / "plan/ios-unit-plan.json"
    ctx = {"source_sha": sha, "run_id": str(run_id), "build_attempt": "1", "run_attempt": "1",
           "artifact_ids": {k: str(a["id"]) for k, a in roles.items()}, "plan_sha256": s.digest(path)}
    plan = s.load_plan(path, require_workspace=False, context=ctx)
    dirty = impacted(policy, plan)
    meta, pending = {}, {}
    evidence = root / "shards"
    evidence.mkdir()
    for shard in plan["shards"]:
        i = shard["index"]
        job = by_job.get(f"iOS unit shard {i}")
        name = s.shard_artifact(plan, i, "1")
        item = by_name.get(name)
        if not job or job["status"] != "completed" or job["conclusion"] != "success":
            pending[str(i)] = {"reason": "no successful job", "job": job and job["id"],
                               "outcome": job and (job["conclusion"] or job["status"]),
                               "artifact": item and item["id"]}
        elif i in dirty or not item or item["expired"]:
            pending[str(i)] = {"reason": "affected" if i in dirty else "missing evidence"}
        else:
            meta[i] = artifact_metadata(item, run_id, sha)
            extract(client, meta[i], evidence / name)
    verified = {}
    for (i, attempt), (directory, value) in s.read_executions(plan, evidence, context=ctx).items():
        require(value["status"] == "passed" and attempt == "1", "Invalid source execution")
        verified[i] = (directory, value)
        meta[i].update(execution_sha256=s.digest(directory / "execution.json"),
                       job=by_job[f"iOS unit shard {i}"]["id"])
    require(set(verified) == set(meta), "Original evidence incomplete")
    proof = {"origin": ctx, "artifacts": roles, "origin_products_sha256": plan["products_sha256"],
             "groups": {str(i): v for i, v in meta.items()}, "fresh": pending,
             "review": hash_json(policy), "shape": shape(plan)}
    return plan, verified, proof


def decision(proof):
    return {"proof": hash_json(proof), "shape": proof["shape"], "index": sorted(map(int, proof["fresh"]))}


def timeout_transition(event):
    return (os.environ.get("GITHUB_EVENT_NAME") == "push"
            and os.environ.get("GITHUB_REF") == "refs/heads/main"
            and event.get("before") == TIMEOUT_BASE)


def matrix(plan, selection, *, strict=False):
    full = [item["index"] for item in plan["shards"]]
    if strict:
        require(selection and selection.get("index") == [2, 8] and shape(plan) == selection.get("shape"),
                "Timeout repair requires the reviewed partition and exactly groups 2 and 8")
    if not selection or shape(plan) != selection["shape"]:
        return full
    indexes = selection["index"]
    require(indexes and indexes == sorted(set(indexes)) and set(indexes) <= set(full)
            and all(type(i) is int for i in indexes), "Invalid fresh group selection")
    return indexes


def check_arguments(tree, expected, observed):
    def visit(node):
        if node["nodeType"] == "Test Case":
            method = s.canonical(s.TARGET + "/" + node["nodeIdentifier"])
            if method in expected:
                require(len(node.get("children", [])) == expected[method], "Incomplete reviewed argument coverage")
                observed.add(method)
        for child in node.get("children", []):
            visit(child)
    for node in tree["testNodes"]:
        visit(node)


def fresh_groups(plan, evidence, indexes):
    """Apply the same one-failed-jobs retry rule to the fresh partition."""
    records = s.read_executions(plan, evidence)
    require({i for i, _ in records} == set(indexes), "Missing or extra fresh groups")
    selected, failed = {}, []
    for i in indexes:
        first = plan["build_attempt"]
        require((i, first) in records, "Missing candidate first execution")
        item = records[i, first]
        retry = records.get((i, str(int(first) + 1)))
        if item[1]["status"] == "failed":
            failed.append({"artifact": item[0].name, "execution_sha256": s.digest(item[0] / "execution.json")})
            require(retry and retry[1]["status"] == "passed", "Candidate group did not pass")
            item = retry
        else:
            require(not retry, "Redundant candidate retry")
        selected[i] = item
    return selected, failed


def reconcile(policy, plan, original, selection, directory, focused, output):
    prior, retained, proof = original
    require(selection == decision(proof) and proof["review"] == hash_json(policy)
            and shape(plan) == shape(prior) == proof["shape"], "Review, inventory or immutable origin changed")
    indexes = matrix(plan, selection, strict=policy["origin_sha"] == ORIGINAL and
                     git("show", "-s", "--format=%P", policy["reviewed_sha"]) == TIMEOUT_FIX)
    require(retained and impacted(policy, plan) <= set(indexes) and not set(indexes).intersection(retained),
            "Attempted reuse of affected or freshly executed groups")
    s.verify_requalification(plan, focused)
    fresh, failures = fresh_groups(plan, directory, indexes)
    results, methods, trees, arguments, observed = [], [], [], 0, set()
    for shard in plan["shards"]:
        i = shard["index"]
        reused = i in retained
        path, envelope = (retained if reused else fresh)[i]
        # Never substitute the candidate's identity for the original runtime.
        receipt = s.receipt(prior if reused else plan, i, path, attempt=envelope["execution_attempt"],
                            context=proof["origin"] if reused else None)
        require(receipt == s.read_json(path / "receipt.json") and receipt["methods"] == shard["methods"],
                "Receipt differs from current partition")
        tree = s.read_json(path / "tests.json")
        if not reused:
            check_arguments(tree, policy["arguments"], observed)
        trees.append(tree)
        methods.extend(receipt["methods"])
        arguments += receipt["parameter_leaves"]
        results.append({"index": i, "reused": reused, "artifact": path.name,
                        "execution_sha256": s.digest(path / "execution.json"),
                        "methods": len(receipt["methods"]), "parameter_leaves": receipt["parameter_leaves"],
                        **{k: envelope[k] for k in ("source_sha", "origin_run_id", "build_attempt",
                                                  "execution_attempt", "plan_sha256", "products_sha256")}})
    require(observed == set(policy["arguments"]) and sorted(methods) == s.hosted_methods(
        plan["inventory"], plan["separate_integrations"]) and len(set(methods)) == len(methods),
        "Incomplete or duplicate internal coverage")
    output.mkdir(parents=True, exist_ok=False)
    s.write_json(output / "tests.json", {"shards": trees})
    s.write_json(output / "summary.json", {"result": "Passed", "totalTestCount": len(methods),
                 "passedTests": len(methods), "failedTests": 0, "skippedTests": 0})
    s.write_json(output / "internal-coverage.json", {"purpose": "internal-testflight", "release_eligible": False,
                 "complete_target": False, "new_full_execution": False, "candidate": s.provenance(plan),
                 "artifact_ids": s.artifact_ids(), "review": policy, "source_evidence": proof,
                 "candidate_failures": failures, "groups": results, "methods": len(methods),
                 "parameter_leaves": arguments, "requalification_sha256": s.digest(focused / "receipt.json"),
                 "separate_integrations": {"status": "not-executed", "methods": plan["separate_integrations"]}})


def startup(client, sha):
    """A scope-only success cannot qualify the separate startup gate."""
    require(SHA.fullmatch(sha), "Missing startup source")
    runs = client.listing("/actions/workflows/ios-startup-safety.yml/runs?head_sha=" + sha,
                          "workflow_runs")["workflow_runs"]
    required = {"Verify pinned Xcode toolchain", "Build startup safety test bundle",
                "Wait for startup simulator boot readiness", "Discover compiled startup tests on the selected simulator",
                "Run startup and migration safety tests"}
    for run in runs:
        if (run["head_sha"] != sha or run["path"] != ".github/workflows/ios-startup-safety.yml"
                or run["status"] != "completed" or run["conclusion"] != "success"
                or run["head_branch"] != "main" or run["event"] not in ("push", "workflow_dispatch", "schedule")):
            continue
        jobs = client.listing(f"/actions/runs/{run['id']}/attempts/{run['run_attempt']}/jobs", "jobs")["jobs"]
        if len(jobs) != 1:
            continue
        job = jobs[0]
        if (job["run_id"] == run["id"] and job["run_attempt"] == run["run_attempt"]
                and job["head_sha"] == sha and job["name"] == "startup-store-recovery"
                and job["status"] == "completed" and job["conclusion"] == "success"
                and required <= {v["name"] for v in job["steps"] if v["conclusion"] == "success"}):
            return {"run": run["id"], "attempt": run["run_attempt"], "job": job["id"], "source": sha}
    raise ValueError("Full successful Startup Safety execution on this exact source is required")


def emit(name, value):
    with open(os.environ["GITHUB_OUTPUT"], "a") as out:
        print(name + "=" + json.dumps(value, separators=(",", ":")), file=out)


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("action", choices=("scope", "matrix", "aggregate", "startup"))
    for name in ("plan", "directory", "requalification-directory", "output"):
        parser.add_argument("--" + name, type=Path)
    args = parser.parse_args()
    if args.action == "startup":
        verified = startup(r.GitHub(REPO), s.identity()["source_sha"])
        with open(os.environ["GITHUB_STEP_SUMMARY"], "a") as out:
            print("Verified full Startup Safety", json.dumps(verified, sort_keys=True), file=out)
        return
    if args.action == "scope":
        # This one transition must stop on drift instead of silently launching
        # the full matrix. All ordinary pushes retain the existing fallback.
        event = s.read_json(os.environ["GITHUB_EVENT_PATH"])
        strict = timeout_transition(event)
        try:
            policy = approval(event)
            if strict:
                require(policy and policy["origin_sha"] == ORIGINAL, "Missing protected timeout repair review")
            if policy:
                with tempfile.TemporaryDirectory() as scratch:
                    _, retained, proof = origin(policy, r.GitHub(REPO), Path(scratch))
                    if strict:
                        require(len(retained) == 14 and decision(proof)["index"] == [2, 8],
                                "Timeout repair lost original passing evidence")
                    if retained:
                        emit("selection", decision(proof))
                        print("Verified original groups", sorted(retained), "fresh groups", decision(proof)["index"])
        except (ValueError, KeyError, TypeError, OSError, zipfile.BadZipFile, subprocess.CalledProcessError) as exc:
            if strict:
                raise
            print("Ineligible review or unavailable origin. Keeping the full matrix.", type(exc).__name__)
        return
    selection = json.loads(os.environ["INTERNAL_SELECTION"], object_pairs_hook=s.unique_object)
    plan = s.load_plan(args.plan, require_workspace=args.action == "matrix")
    if args.action == "matrix":
        indexes = matrix(plan, selection, strict=timeout_transition(s.read_json(os.environ["GITHUB_EVENT_PATH"])))
        if len(indexes) < len(plan["shards"]):
            emit("matrix", {"index": indexes})
            emit("internal", True)
        else:
            print("Inventory or partition changed. Keeping the full unit matrix.")
        return
    policy = approval(s.read_json(os.environ["GITHUB_EVENT_PATH"]))
    require(policy is not None, "Internal review missing at aggregation")
    with tempfile.TemporaryDirectory() as scratch:
        client = r.GitHub(REPO)
        original = origin(policy, client, Path(scratch))
        reconcile(policy, plan, original, selection, args.directory, args.requalification_directory, args.output)


if __name__ == "__main__":
    main()
