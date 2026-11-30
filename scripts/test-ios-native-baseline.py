#!/usr/bin/env python3
"""Adversarial checks for original-artifact reuse; no network or native run."""
import copy
import importlib.util
import io
import json
from pathlib import Path
import stat
import tempfile
import unittest
from unittest.mock import patch
import zipfile

spec = importlib.util.spec_from_file_location('baseline', Path(__file__).with_name('ios-native-baseline.py'))
b = importlib.util.module_from_spec(spec)
spec.loader.exec_module(b)


def archive(name='evidence.json', data=b'{}', mode=None):
    stream = io.BytesIO()
    with zipfile.ZipFile(stream, 'w') as z:
        entry = zipfile.ZipInfo(name)
        if mode is not None:
            entry.create_system = 3
            entry.external_attr = mode << 16
        z.writestr(entry, data)
    return stream.getvalue()


def fixture():
    pin = dict(run_id=123, attempt=1, source_sha='a' * 40, plan_sha256='b' * 64,
               products_sha256='c' * 64, methods=16, compiled_methods=17)
    roles = b.artifact_roles(pin)
    raw = archive()
    artifacts = [dict(id=i + 1, name=name, digest='sha256:' + b.r.sha256(raw), size_in_bytes=len(raw),
                      expired=False, workflow_run=dict(id=123, head_sha=pin['source_sha']))
                 for i, name in enumerate([*roles, 'ios-unit-products-123-attempt-1'])]
    fields = ('id', 'name', 'digest', 'size_in_bytes')
    pin['artifacts'] = [{k: a[k] for k in fields} for a in artifacts[:-1]]
    pin['products_artifact'] = {k: artifacts[-1][k] for k in fields}
    run = dict(id=123, head_sha=pin['source_sha'], run_attempt=1, status='completed', conclusion='success',
               path='.github/workflows/ios-build-and-test.yml', event='push')
    jobs = dict(total_count=16, jobs=[dict(run_id=123, head_sha=pin['source_sha'], run_attempt=1,
                status='completed', conclusion='success', name=f'iOS unit shard {i}') for i in range(16)])
    return pin, dict(run=run, jobs=jobs, artifacts=artifacts), raw


class BaselineTests(unittest.TestCase):
    def test_report_does_not_claim_product_archive_bytes_or_new_execution(self):
        pin, _, _ = fixture()
        report = b.verification_report({'source_sha': 'e' * 40}, pin, {'methods': 16})
        self.assertEqual(report['products_archive_verification'],
                         'API metadata and plan/receipt digest binding; archive bytes not downloaded')
        self.assertFalse(report['new_native_execution'])
        self.assertFalse(report['release_authority'])
        self.assertEqual(report['baseline_source'], pin['source_sha'])

    def test_pinned_complete_original_attempt(self):
        pin, meta, _ = fixture()
        self.assertEqual(len(b.validate_metadata(pin, **meta)), 18)
        for event in ('push', 'workflow_dispatch'):
            meta['run']['event'] = event
            b.validate_metadata(pin, **meta)

    def test_failed_foreign_incomplete_or_untrusted_run(self):
        for key, value in [('id', 124), ('head_sha', 'd' * 40), ('run_attempt', 2),
                           ('status', 'in_progress'), ('conclusion', 'failure'),
                           ('path', 'other.yml'), ('event', 'pull_request')]:
            pin, meta, _ = fixture(); meta['run'][key] = value
            with self.subTest(key=key), self.assertRaises(ValueError): b.validate_metadata(pin, **meta)

    def test_missing_duplicate_failed_or_foreign_shard(self):
        for change in ('missing', 'duplicate', 'failed', 'foreign', 'attempt', 'truncated', 'out_of_range'):
            pin, meta, _ = fixture(); jobs = meta['jobs']['jobs']
            if change == 'missing': jobs.pop(); meta['jobs']['total_count'] -= 1
            if change == 'duplicate': jobs[1]['name'] = jobs[0]['name']
            if change == 'failed': jobs[0]['conclusion'] = 'failure'
            if change == 'foreign': jobs[0]['head_sha'] = 'f' * 40
            if change == 'attempt': jobs[0]['run_attempt'] = 2
            if change == 'truncated': meta['jobs']['total_count'] += 1
            if change == 'out_of_range': jobs[0]['name'] = 'iOS unit shard 16'
            with self.subTest(change=change), self.assertRaises(ValueError): b.validate_metadata(pin, **meta)

    def test_missing_duplicate_expired_foreign_or_changed_artifact(self):
        for change in ('missing', 'duplicate', 'expired', 'foreign_run', 'foreign_source', 'digest', 'size', 'products', 'pin'):
            pin, meta, _ = fixture(); artifacts = meta['artifacts']
            if change == 'missing': artifacts.pop(0)
            if change == 'duplicate': artifacts.append(copy.deepcopy(artifacts[0]))
            if change == 'expired': artifacts[0]['expired'] = True
            if change == 'foreign_run': artifacts[0]['workflow_run']['id'] += 1
            if change == 'foreign_source': artifacts[0]['workflow_run']['head_sha'] = 'e' * 40
            if change == 'digest': artifacts[0]['digest'] = 'sha256:' + 'f' * 64
            if change == 'size': artifacts[0]['size_in_bytes'] += 1
            if change == 'products': artifacts[-1]['id'] += 1
            if change == 'pin': pin['artifacts'].append(copy.deepcopy(pin['artifacts'][0]))
            with self.subTest(change=change), self.assertRaises(ValueError): b.validate_metadata(pin, **meta)

    def retained(self, root):
        pin, meta, raw = fixture()
        root.mkdir(); (root / 'archives').mkdir()
        b.shards.write_json(root / 'metadata.json', meta)
        for a in meta['artifacts'][:-1]:
            (root / 'archives' / f"{a['id']}.zip").write_bytes(raw)
            b.r.safe_unzip(raw, root / b.artifact_roles(pin)[a['name']])
        return pin, meta

    def test_original_bytes_and_extracted_tree_are_both_required(self):
        for change in ('corrupt', 'extra_archive', 'extra_file', 'changed_file', 'linked', 'metadata'):
            with self.subTest(change=change), tempfile.TemporaryDirectory() as tmp:
                root = Path(tmp).resolve() / 'input'; pin, meta = self.retained(root)
                if change == 'corrupt': (root / 'archives/1.zip').write_bytes(b'corrupt')
                if change == 'extra_archive': (root / 'archives/extra.zip').write_bytes(b'other')
                if change == 'extra_file': (root / 'plan/extra').write_bytes(b'other')
                if change == 'changed_file': (root / 'plan/evidence.json').write_bytes(b'changed')
                if change == 'linked': (root / 'link').symlink_to(root / 'plan')
                if change == 'metadata': meta['extra'] = {}; b.shards.write_json(root / 'metadata.json', meta)
                with self.assertRaises(ValueError): b.verify(pin, root, root.parent / 'out')

    def test_pinned_unsafe_zip_cannot_be_accepted(self):
        for raw in (archive('../escape'), archive('linked', b'target', stat.S_IFLNK | 0o777)):
            with tempfile.TemporaryDirectory() as tmp:
                root = Path(tmp).resolve() / 'input'; pin, meta = self.retained(root)
                a = meta['artifacts'][0]
                a.update(digest='sha256:' + b.r.sha256(raw), size_in_bytes=len(raw))
                pin['artifacts'][0].update(digest=a['digest'], size_in_bytes=len(raw))
                (root / 'archives/1.zip').write_bytes(raw)
                b.shards.write_json(root / 'metadata.json', meta)
                with self.assertRaises(ValueError): b.verify(pin, root, root.parent / 'out')

    def test_aggregate_is_recomputed_not_trusted(self):
        for failure in ('none', 'missing', 'failed', 'aggregate_failure', 'inventory'):
            with self.subTest(failure=failure), tempfile.TemporaryDirectory() as tmp:
                root = Path(tmp).resolve() / 'input'; pin, _ = self.retained(root)
                def write_aggregate(*args, **kwargs):
                    if failure == 'aggregate_failure': raise ValueError('skipped receipt')
                    args[3].mkdir()
                    b.shards.write_json(args[3] / 'coverage.json', dict(methods=15 if failure == 'inventory' else 16, compiled_methods=17))
                with patch.object(b.shards, 'load_plan', return_value={'products_sha256': pin['products_sha256']}) as plan, \
                     patch.object(b.shards, 'selected_executions', return_value=([{}] * (15 if failure == 'missing' else 16), ['failed'] if failure == 'failed' else [])), \
                     patch.object(b.shards, 'write_aggregate', side_effect=write_aggregate):
                    if failure == 'none':
                        self.assertEqual(b.verify(pin, root, root.parent / 'out')['methods'], 16)
                        self.assertEqual(plan.call_args.kwargs['context']['artifact_ids']['products'], '19')
                    else:
                        with self.assertRaises(ValueError): b.verify(pin, root, root.parent / 'out')


if __name__ == '__main__':
    unittest.main()
