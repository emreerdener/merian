#!/usr/bin/env python3
"""Adversarial internal-only coverage tests with real shard receipts and Git trees."""
import copy
import importlib.util
import io
import json
import os
from pathlib import Path
import shutil
import subprocess
import tempfile
import unittest
from unittest.mock import patch
import zipfile


def module(name):
    spec = importlib.util.spec_from_file_location(name, Path(__file__).with_name(name + ".py"))
    value = importlib.util.module_from_spec(spec)
    spec.loader.exec_module(value)
    return value


it = module("ios-internal-testflight")
fixtures = module("test-ios-unit-shards")
s = it.s
LEAF = "apps/ios/MerianTests/Alpha.swift"


def policy(base, reviewed, path=LEAF, old="1" * 40, new="2" * 40):
    return {"origin_sha": base, "origin_run": 1234, "reviewed_sha": reviewed,
            "purpose": "internal-testflight", "arguments": {"merianTests/Alpha/parameter(value:)": 2},
            "changes": {path: {"before": old, "after": new, "suites": ["merianTests/Alpha"]}}}


class ReviewTests(unittest.TestCase):
    def git(self, *args):
        return subprocess.check_output(["git", *args], cwd=self.root, text=True).strip()

    def commit(self):
        self.git("add", ".")
        self.git("commit", "-qm", "fixture")
        return self.git("rev-parse", "HEAD")

    def setUp(self):
        directory = tempfile.TemporaryDirectory()
        self.addCleanup(directory.cleanup)
        self.root = Path(directory.name)
        self.git("init", "-q")
        self.git("config", "user.name", "Review Fixture")
        self.git("config", "user.email", "fixture@example.invalid")
        self.git("config", "commit.gpgsign", "false")
        self.path = self.root / LEAF
        self.path.parent.mkdir(parents=True)
        self.path.write_text("original")
        self.base = self.commit()
        self.path.write_text("reviewed")
        self.pin = policy(self.base, None, LEAF,
                          self.git("rev-parse", self.base + ":" + LEAF), self.git("hash-object", LEAF))
        self.final = self.root / it.POLICY
        self.final.parent.mkdir(parents=True)
        del self.pin["reviewed_sha"]
        self.final.write_text(json.dumps(self.pin))
        self.reviewed = self.commit()
        self.pin["reviewed_sha"] = self.reviewed
        self.final.write_text(json.dumps(self.pin))
        self.head = self.commit()
        self.event = {"ref": "refs/heads/main", "forced": False, "deleted": False,
                      "before": self.base, "after": self.head}
        for p in (patch.object(it.r, "ROOT", self.root), patch.dict(os.environ, {
                "GITHUB_REPOSITORY": it.REPO, "GITHUB_SHA": self.head,
                "GITHUB_EVENT_NAME": "push", "GITHUB_REF": "refs/heads/main",
                "GITHUB_REF_PROTECTED": "true"})):
            p.start()
            self.addCleanup(p.stop)

    def test_exact_review_and_explicit_opt_in_only(self):
        self.assertEqual(it.approval(self.event), self.pin)
        for event in ("workflow_dispatch", "pull_request", "merge_group", "schedule"):
            with patch.dict(os.environ, GITHUB_EVENT_NAME=event):
                self.assertIsNone(it.approval(self.event))
        self.assertIsNone(it.approval(dict(self.event, forced=True)))
        with self.assertRaises(ValueError):
            it.approval(dict(self.event, before="0" * 40))
        self.path.write_text("unreviewed successor")
        os.environ["GITHUB_SHA"] = self.commit()
        self.assertIsNone(it.approval(dict(self.event, after=os.environ["GITHUB_SHA"])))

    def test_ref_protection_must_be_confirmed(self):
        with patch.dict(os.environ, GITHUB_REF_PROTECTED="false"):
            self.assertIsNone(it.approval(self.event))
            del os.environ["GITHUB_REF_PROTECTED"]
            self.assertIsNone(it.approval(self.event))

    def test_timeout_successor_is_bound_to_parent_and_protected_main_transition(self):
        # This fixture stands in for two immutable reviewed trees. The prior
        # main tip is deliberately different from the direct receipt origin.
        with patch.object(it, "ORIGINAL", self.base), patch.object(it, "TIMEOUT_BASE", "a" * 40), \
             patch.object(it, "TIMEOUT_FIX", self.reviewed), patch.object(it, "TIMEOUT_TESTS", {LEAF}), \
             patch.object(it, "TIMEOUT_CONTROLS", {it.POLICY}):
            self.git("checkout", "-q", "--detach", self.reviewed)
            self.pin["origin_run"] = 49038589568
            del self.pin["reviewed_sha"]
            self.final.write_text(json.dumps(self.pin))
            self.pin["reviewed_sha"] = self.commit()
            self.final.write_text(json.dumps(self.pin))
            head = self.commit()
            event = dict(self.event, after=head, before=it.TIMEOUT_BASE)
            os.environ["GITHUB_SHA"] = head
            self.assertTrue(it.timeout_transition(event))
            self.assertFalse(it.timeout_transition(self.event))
            self.assertEqual(it.approval(event), self.pin)
            with patch.dict(os.environ, GITHUB_REF_PROTECTED="false"):
                self.assertIsNone(it.approval(event))
            with self.assertRaises(ValueError):
                it.approval(dict(event, before="c" * 40))
            with self.assertRaises(ValueError):
                it.check_delta(dict(self.pin, origin_run=1), successor=True)
            with patch.object(it, "TIMEOUT_FIX", self.base):
                with self.assertRaises(ValueError):
                    it.approval(event)
            self.git("checkout", "-q", "--detach", self.reviewed)
            (self.root / "Run.swift").write_text("unexpected app edit")
            del self.pin["reviewed_sha"]
            self.final.write_text(json.dumps(self.pin))
            self.pin["reviewed_sha"] = self.commit()
            self.final.write_text(json.dumps(self.pin))
            os.environ["GITHUB_SHA"] = self.commit()
            with self.assertRaisesRegex(ValueError, "review delta"):
                it.approval(dict(event, after=os.environ["GITHUB_SHA"]))

    def test_missing_receipt_stops_timeout_scope_before_matrix(self):
        event = dict(self.event, before=it.TIMEOUT_BASE)
        with (patch.dict(os.environ, GITHUB_EVENT_PATH="event.json"),
              patch.object(it.s, "read_json", return_value=event),
              patch.object(it, "approval", return_value={"origin_sha": it.ORIGINAL}),
              patch.object(it.r, "GitHub"),
              patch.object(it, "origin", return_value=(None, dict.fromkeys(range(13)), {})),
              patch.object(it, "emit") as emit,
              patch("sys.argv", ["verifier", "scope"])):
            with self.assertRaisesRegex(ValueError, "lost original passing evidence"):
                it.main()
            emit.assert_not_called()

    def test_timeout_matrix_fails_closed_on_drift(self):
        plan = {"shards": [{"index": i} for i in range(16)]}
        with patch.object(it, "shape", return_value="compiled"):
            self.assertEqual(it.matrix(plan, {"index": [2, 8], "shape": "compiled"}, strict=True), [2, 8])
            for selection in [None, {"index": [2], "shape": "compiled"},
                              {"index": [2, 8], "shape": "other"},
                              {"index": [2, 8, 9], "shape": "compiled"}]:
                with self.assertRaisesRegex(ValueError, "reviewed partition"):
                    it.matrix(plan, selection, strict=True)

    def test_unlisted_input_and_stale_object(self):
        bad = copy.deepcopy(self.pin)
        bad["changes"][LEAF]["after"] = "0" * 40
        with self.assertRaises(ValueError):
            it.check_delta(bad)
        for name in ["apps/ios/Merian/Feature.swift", "project.yml", ".github/workflows/ios-startup-safety.yml",
                     "Package.resolved", "services/supabase/functions/entry.ts", "apps/ios/TestSupport/Fixture.swift"]:
            with self.subTest(name=name), patch.object(it, "changed", return_value={
                    name: ("100644", "100644", "1" * 40, "2" * 40, "M")}):
                with self.assertRaises(ValueError):
                    it.check_delta(self.pin)
                if "TestSupport" not in name:
                    with self.assertRaises(ValueError):
                        it.check_delta(policy(self.base, self.reviewed, name))

    def test_mode_change_deletion_rename_and_missing_owner(self):
        for old, new, kind in (("100644", "120000", "T"), ("100644", "100755", "M"),
                               ("000000", "100644", "A"), ("100644", "000000", "D"), ("100644", "100644", "R")):
            with patch.object(it, "changed", return_value={LEAF: (old, new, "1" * 40, "2" * 40, kind)}):
                with self.assertRaises(ValueError):
                    it.check_delta(policy(self.base, self.reviewed))
        self.pin["changes"][LEAF]["suites"] = []
        with self.assertRaises(ValueError):
            it.check_delta(self.pin)

    def test_last_commit_cannot_rewrite_reviewed_consumers(self):
        self.pin["changes"][LEAF]["suites"].append("merianTests/Z")
        self.final.write_text(json.dumps(self.pin))
        self.git("add", it.POLICY)
        self.git("commit", "--amend", "--no-edit", "-q")
        os.environ["GITHUB_SHA"] = self.git("rev-parse", "HEAD")
        self.event["after"] = os.environ["GITHUB_SHA"]
        with self.assertRaisesRegex(ValueError, "classification"):
            it.approval(self.event)

    def test_extra_metadata_cannot_authorize(self):
        self.final.write_text(json.dumps(dict(self.pin, ignore_failures=True)))
        os.environ["GITHUB_SHA"] = self.commit()
        self.event["after"] = os.environ["GITHUB_SHA"]
        with self.assertRaises(ValueError):
            it.approval(self.event)


class Actions:
    """Supply synthetic, independently hashed first-attempt Actions archives."""
    def __init__(self, fixture, evidence, failed):
        sha = fixture.plan["source_sha"]
        self.run = {"head_sha": sha, "id": 1234, "run_attempt": 1, "head_branch": "main", "event": "push",
                    "path": ".github/workflows/ios-build-and-test.yml", "status": "completed", "conclusion": "failure"}
        self.jobs, self.files, self.raw = [], [], {}
        self.job("Compile and inventory iOS unit tests")
        self.archive("ios-unit-plan-1234-attempt-1", 102, {"ios-unit-plan.json": fixture.plan_file.read_bytes()})
        self.archive("ios-unit-products-1234-attempt-1", 101, {})
        self.archive("ios-unit-requalification-1234-attempt-1", 103, {})
        for item in fixture.plan["shards"]:
            i = item["index"]
            name = s.shard_artifact(fixture.plan, i, "1")
            self.job(f"iOS unit shard {i}", i != failed)
            self.archive(name, 110 + i, {p.name: p.read_bytes() for p in (evidence / name).iterdir()})

    def job(self, name, passed=True):
        self.jobs.append({"head_sha": self.run["head_sha"], "run_id": 1234, "run_attempt": 1, "id": len(self.jobs) + 1,
                          "name": name, "status": "completed", "conclusion": "success" if passed else "failure"})

    def archive(self, name, number, files):
        data = io.BytesIO()
        with zipfile.ZipFile(data, "w") as archive:
            for path, contents in files.items():
                archive.writestr(path, contents)
        raw = data.getvalue()
        self.raw[number] = raw
        self.files.append({"id": number, "name": name, "digest": "sha256:" + it.r.sha256(raw),
                           "size_in_bytes": len(raw), "expired": False, "workflow_run": self.run})

    def bytes(self, path):
        return self.raw[int(path.split("/")[-2])]

    def json(self, path):
        return self.run

    def listing(self, path, key):
        return {key: {"jobs": self.jobs, "artifacts": self.files, "workflow_runs": [self.run]}[key]}


class QualificationTests(unittest.TestCase):
    def setUp(self):
        self.base = fixtures.ShardTests()
        self.base.setUp()
        self.addCleanup(self.base.doCleanups)
        self.policy = policy(self.base.plan["source_sha"], "b" * 40)
        self.changed, = it.impacted(self.policy, self.base.plan)
        self.failed = next(i for i in range(len(self.base.plan["shards"])) if i != self.changed)
        self.client = Actions(self.base, self.base.evidence(), self.failed)
        self.fresh = fixtures.ShardTests()
        self.fresh.setUp()
        self.addCleanup(self.fresh.doCleanups)
        os.environ.update(GITHUB_SHA="c" * 40, GITHUB_RUN_ID="7777", IOS_UNIT_PLAN_ID="201",
                          IOS_UNIT_PRODUCTS_ID="202", IOS_UNIT_REQUALIFICATION_ID="203")
        self.fresh.plan.update(source_sha="c" * 40, origin_run_id="7777", products_sha256="e" * 64)
        self.fresh.save_plan()
        shutil.rmtree(self.fresh.focused)
        self.fresh.focused = self.fresh.requalification_evidence()
        self.dir = self.fresh.evidence()
        for p in list(self.dir.iterdir()):
            if int(p.name.split("-")[-1]) in (self.changed, self.failed):
                p.rename(p.with_name(p.name.replace("-1234-", "-7777-")))
            else:
                shutil.rmtree(p)
        self.out = self.fresh.root / "out"

    def original(self):
        return it.origin(self.policy, self.client, Path(tempfile.mkdtemp(dir=self.base.root)))

    def aggregate(self, prior, selection=None):
        it.reconcile(self.policy, self.fresh.plan, prior, selection or it.decision(prior[2]),
                     self.dir, self.fresh.focused, self.out)

    def test_reuse_keeps_both_identities_and_covers_missing_and_affected(self):
        prior = self.original()
        self.assertEqual(it.matrix(self.fresh.plan, it.decision(prior[2])), sorted([self.changed, self.failed]))
        self.aggregate(prior)
        receipt = s.read_json(self.out / "internal-coverage.json")
        self.assertFalse(receipt["release_eligible"])
        self.assertFalse((self.out / "coverage.json").exists())
        self.assertEqual(receipt["methods"], len(self.fresh.ordinary))
        self.assertEqual(receipt["separate_integrations"]["status"], "not-executed")
        for item in receipt["groups"]:
            expected = item["index"] not in (self.changed, self.failed)
            self.assertEqual(item["reused"], expected)
            self.assertEqual(item["source_sha"], ("a" if expected else "c") * 40)

    def test_corrupt_zip_incomplete_origin_and_wrong_source(self):
        self.client.run["status"] = "in_progress"
        with self.assertRaises(RuntimeError):
            self.original()
        self.client.run["status"] = "completed"
        self.client.jobs[0]["head_sha"] = "f" * 40
        with self.assertRaises(ValueError):
            self.original()
        self.client.jobs[0]["head_sha"] = self.policy["origin_sha"]
        self.client.raw[102] += b"corrupt"
        with self.assertRaises(ValueError):
            self.original()

    def test_missing_success_requires_new_execution(self):
        prior = self.original()
        i = next(iter(prior[1]))
        self.client.files = [entry for entry in self.client.files if entry["id"] != 110 + i]
        new = self.original()
        self.assertIn(i, it.decision(new[2])["index"])
        with self.assertRaises(ValueError):
            self.aggregate(new)
        with self.assertRaises(ValueError):
            self.aggregate(new, it.decision(prior[2]))

    def test_changed_inventory_or_partition_requires_full_matrix(self):
        prior = self.original()
        self.fresh.plan["inventory"].append("merianTests/Beta/new")
        self.assertEqual(len(it.matrix(self.fresh.plan, it.decision(prior[2]))), len(self.base.plan["shards"]))
        with self.assertRaises(ValueError):
            self.aggregate(prior)

    def test_shared_fixture_requires_every_reviewed_consumer(self):
        leaf = self.policy["changes"].pop(LEAF)
        self.policy["changes"]["apps/ios/TestSupport/Fixture.swift"] = leaf
        leaf["suites"].append("merianTests/Beta")
        beta = next(t["index"] for t in self.fresh.plan["shards"] if "merianTests/Beta" in t["suites"])
        self.assertIn(beta, it.decision(self.original()[2])["index"])
        leaf["suites"].append("merianTests/Unknown")
        with self.assertRaises(ValueError):
            self.original()

    def test_tampered_fresh_result_and_missing_parameter(self):
        prior = self.original()
        key = next(iter(self.policy["arguments"]))
        self.policy["arguments"][key] = 3
        with self.assertRaisesRegex(ValueError, "argument coverage"):
            self.aggregate(self.original())
        self.policy["arguments"][key] = 2
        (next(self.dir.iterdir()) / "summary.json").write_text("{}")
        with self.assertRaises(ValueError):
            self.aggregate(prior)

    def test_cannot_skip_startup_or_use_origin_startup(self):
        self.client.run.update(path=".github/workflows/ios-startup-safety.yml", conclusion="success")
        self.client.jobs = self.client.jobs[:1]
        job = self.client.jobs[0]
        job.update(name="startup-store-recovery", steps=[{"name": v, "conclusion": "success"} for v in (
            "Verify pinned Xcode toolchain", "Build startup safety test bundle",
            "Wait for startup simulator boot readiness", "Discover compiled startup tests on the selected simulator",
            "Run startup and migration safety tests")])
        sha = self.client.run["head_sha"]
        self.assertEqual(it.startup(self.client, sha)["job"], job["id"])
        with self.assertRaises(ValueError):
            it.startup(self.client, "e" * 40)
        for index in (-2, -1):
            job["steps"][index]["conclusion"] = "skipped"
            with self.assertRaises(ValueError):
                it.startup(self.client, sha)
            job["steps"][index]["conclusion"] = "success"


if __name__ == "__main__":
    unittest.main()
