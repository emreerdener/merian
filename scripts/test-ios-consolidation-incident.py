#!/usr/bin/env python3
"""Incident evidence must bind actual commands, compiled inputs and passed methods."""
import copy
import importlib.util
from pathlib import Path
import tempfile
import unittest
from unittest.mock import patch


def module(name, filename):
    spec = importlib.util.spec_from_file_location(name, Path(__file__).with_name(filename))
    value = importlib.util.module_from_spec(spec)
    spec.loader.exec_module(value)
    return value


i = module('incident', 'ios-consolidation-incident.py')
fixtures = module('fixtures', 'test-ios-consolidation-followups.py')


class IncidentTests(unittest.TestCase):
    def journey_fixture(self):
        path = 'apps/ios/Merian/Core/Example.swift'
        old = {'mode': '100644', 'type': 'blob', 'object': 'a' * 40}
        new = {**old, 'object': 'b' * 40}
        delta = dict(path=path, before=old, after=new, review='Reviewed source and regression.')
        record = dict(requirement='mixed-media-identify', source_sha='original', owned_paths=['apps/ios/Merian/Core'])
        pin = dict(prior_product_source='prior', product_source='product', reviewed_delta=[delta],
                   runs=[dict(id='fresh', accepted_methods=['Tests/testPreservation'])],
                   change_coverage={path: [dict(run='fresh', method='Tests/testPreservation')]})
        trees = {'original': {path: old}, 'prior': {path: old}, 'product': {path: new}}
        return {'incident_successor': pin}, record, trees

    def test_unchanged_historical_journey_still_checks_incident_delta(self):
        policy, record, trees = self.journey_fixture()
        with patch.object(i, 'frozen_policy', return_value={}), \
             patch.object(i.a, 'tree_entries', side_effect=trees.__getitem__), \
             patch.object(i.a, 'product_tree', return_value=trees['product']), \
             patch.object(i.f, 'journey_applicability') as historical:
            i.journey_applicability(policy, record, 'candidate')
            historical.assert_not_called()
            policy['incident_successor']['reviewed_delta'] = []
            with self.assertRaisesRegex(ValueError, 'Unreviewed follow-up delta'):
                i.journey_applicability(policy, record, 'candidate')

    def test_changed_historical_journey_requires_existing_review(self):
        policy, record, trees = self.journey_fixture()
        trees['original'] = {}
        with patch.object(i, 'frozen_policy', return_value={}), \
             patch.object(i.a, 'tree_entries', side_effect=trees.__getitem__), \
             patch.object(i.f, 'journey_applicability', side_effect=ValueError('Missing journey impact review')) as historical:
            with self.assertRaisesRegex(ValueError, 'Missing journey impact review'):
                i.journey_applicability(policy, record, 'candidate')
            historical.assert_called_once_with({}, record, 'prior')

    def test_unchanged_historical_journey_cannot_hide_unaccepted_incident_method(self):
        policy, record, trees = self.journey_fixture()
        policy['incident_successor']['runs'][0]['accepted_methods'] = []
        with patch.object(i, 'frozen_policy', return_value={}), \
             patch.object(i.a, 'tree_entries', side_effect=trees.__getitem__), \
             patch.object(i.a, 'product_tree', return_value=trees['product']):
            with self.assertRaisesRegex(ValueError, 'unaccepted method'):
                i.journey_applicability(policy, record, 'candidate')

    def test_unchanged_historical_journey_cannot_hide_later_product_change(self):
        policy, record, trees = self.journey_fixture()
        with patch.object(i, 'frozen_policy', return_value={}), \
             patch.object(i.a, 'tree_entries', side_effect=trees.__getitem__), \
             patch.object(i.a, 'product_tree', side_effect=[{}, trees['product']]):
            with self.assertRaisesRegex(ValueError, 'Journey candidate product changed'):
                i.journey_applicability(policy, record, 'candidate')

    def fixture(self, root, failed=False):
        device = '11111111-1111-1111-1111-111111111111'
        summary, tree, selectors = fixtures.fixture(failed=failed)
        tree['devices'][0]['deviceId'] = device
        entries = {'apps/ios/test.swift': {'mode': '100644', 'type': 'blob', 'object': 'a' * 40, 'sha256': 'b' * 64}}
        snapshot = dict(head='c' * 40, source_state='dirty', fingerprint=i.f.fingerprint(entries), entries=entries)
        root.mkdir(exist_ok=True); (root / 'local-ios/result.xcresult').mkdir(parents=True)
        (root / 'local-ios/result.xcresult/data').write_bytes(b'original')
        args = ['test', '-configuration', 'HistoryTesting', '-destination', 'id=' + device,
                '-parallel-testing-enabled', 'NO'] + ['-only-testing:' + s for s in selectors]
        bundle = root / 'local-ios/result.xcresult'
        marker = f"Embedded iOS build provenance: revision={snapshot['head']} fingerprint={snapshot['fingerprint']} state=dirty"
        log = ('python3 scripts/local-ios-build.py run simulator -- ' + ' '.join(args) + '\nResult bundle: ' + str(bundle) + '\n'
               '    /Applications/Xcode.app/Contents/Developer/usr/bin/xcodebuild -resultBundlePath ' + str(bundle) + ' '
               + ' '.join(args + ['CODE_SIGNING_ALLOWED=YES', 'CODE_SIGN_IDENTITY=-']) + '\nSDKROOT = iphonesimulator27.2\n'
               + marker + '\n' + ('** TEST FAILED **' if failed else '** TEST SUCCEEDED **') + '\n')
        for name, value in [('before.json', snapshot), ('after.json', snapshot), ('summary.json', summary), ('tests.json', tree)]:
            i.a.shards.write_json(root / name, value)
        (root / 'build.log').write_text(log)
        pin = dict(id='example', head=snapshot['head'], fingerprint=snapshot['fingerprint'], source_kind='before_after_complete_map',
                   snapshot='before.json', snapshot_after='after.json', log='build.log', summary='summary.json', tests='tests.json',
                   bundle='local-ios/result.xcresult', bundle_sha256=i.a.bundle_digest(bundle), configuration='HistoryTesting',
                   destination='id=' + device, selectors=selectors, exit_code=2 if failed else 0, review='Review direct source scope.', review_state='approved',
                   applicability_source='d' * 40, compiled_delta=[], product_delta=[], accepted_methods=selectors, inventory=i.f.inventory(summary, tree, selectors))
        pin['files'] = {n: i.a.shards.digest(root / n) for n in ('before.json', 'after.json', 'build.log', 'summary.json', 'tests.json')}
        policy = {'product_paths': ['apps/ios'], 'incident_successor': {'product_source': 'd' * 40, 'retained_product_source': 'c' * 40}}
        target = {p: {k: v for k, v in e.items() if k != 'sha256'} for p, e in entries.items()}
        return pin, policy, target, dict(summary=summary, tests=tree)

    def verify(self, pin, root, policy, target, raw):
        with patch.object(i.a, 'tree_entries', return_value=target), patch.object(i.a, 'extract', return_value=raw):
            return i.verify_run(pin, root, policy)

    def test_dirty_full_map_binds_command_source_and_methods(self):
        with tempfile.TemporaryDirectory() as tmp:
            root = Path(tmp).resolve(); pin, policy, target, raw = self.fixture(root)
            result = self.verify(pin, root, policy, target, raw)
            self.assertEqual(result['source']['state'], 'dirty')
            self.assertEqual(result['accepted_methods'], pin['selectors'])
            self.assertEqual(result['original_failed_methods'], [])

    def test_non_authoritative_capture_note_does_not_replace_source_comparison(self):
        with tempfile.TemporaryDirectory() as tmp:
            root = Path(tmp).resolve(); pin, policy, target, raw = self.fixture(root)
            after = i.a.shards.read_json(root / 'after.json'); after['matches_before'] = True
            i.a.shards.write_json(root / 'after.json', after); pin['files']['after.json'] = i.a.shards.digest(root / 'after.json')
            self.verify(pin, root, policy, target, raw)
            after['entries'] = {}
            i.a.shards.write_json(root / 'after.json', after); pin['files']['after.json'] = i.a.shards.digest(root / 'after.json')
            with self.assertRaises(ValueError): self.verify(pin, root, policy, target, raw)

    def test_changed_snapshot_cannot_be_hidden_by_repinning_file_digest(self):
        for change in ('missing_entry', 'after', 'clean', 'head'):
            with self.subTest(change=change), tempfile.TemporaryDirectory() as tmp:
                root = Path(tmp).resolve(); pin, policy, target, raw = self.fixture(root)
                name = 'after.json' if change == 'after' else 'before.json'
                snapshot = i.a.shards.read_json(root / name)
                if change == 'missing_entry': snapshot['entries'] = {}
                if change in ('after', 'head'): snapshot['head'] = 'e' * 40
                if change == 'clean': snapshot['source_state'] = 'clean'
                i.a.shards.write_json(root / name, snapshot)
                pin['files'][name] = i.a.shards.digest(root / name)
                with self.assertRaises(ValueError): self.verify(pin, root, policy, target, raw)

    def test_repinning_a_truncated_map_still_requires_reviewed_head_delta(self):
        with tempfile.TemporaryDirectory() as tmp:
            root = Path(tmp).resolve(); pin, policy, target, raw = self.fixture(root)
            # The head has another tracked input outside the native product.
            target['scripts/control.py'] = dict(target['apps/ios/test.swift'])
            with self.assertRaisesRegex(ValueError, 'Unreviewed follow-up delta'):
                self.verify(pin, root, policy, target, raw)

    def test_unreviewed_dirty_change_outside_product_is_rejected(self):
        with tempfile.TemporaryDirectory() as tmp:
            root = Path(tmp).resolve(); pin, policy, target, raw = self.fixture(root)
            snapshot = i.a.shards.read_json(root / 'before.json')
            snapshot['entries']['scripts/extra.py'] = dict(snapshot['entries']['apps/ios/test.swift'])
            old = pin['fingerprint']; pin['fingerprint'] = i.f.fingerprint(snapshot['entries'])
            snapshot['fingerprint'] = pin['fingerprint']
            for name in ('before.json', 'after.json'):
                i.a.shards.write_json(root / name, snapshot)
                pin['files'][name] = i.a.shards.digest(root / name)
            (root / 'build.log').write_text((root / 'build.log').read_text().replace(old, pin['fingerprint']))
            pin['files']['build.log'] = i.a.shards.digest(root / 'build.log')
            with self.assertRaisesRegex(ValueError, 'Unreviewed follow-up delta'):
                self.verify(pin, root, policy, target, raw)

    def test_scoped_or_unknown_source_kinds_are_rejected(self):
        for kind in ('scoped_map', 'clean', 'unknown'):
            with self.subTest(kind=kind), tempfile.TemporaryDirectory() as tmp:
                root = Path(tmp).resolve(); pin, policy, target, raw = self.fixture(root)
                pin['source_kind'] = kind
                with self.assertRaises(ValueError): self.verify(pin, root, policy, target, raw)

    def test_later_complete_map_requires_same_original_embedded_identity(self):
        with tempfile.TemporaryDirectory() as tmp:
            root = Path(tmp).resolve(); pin, policy, target, raw = self.fixture(root)
            pin.update(source_kind='log_bound_complete_map', map_capture_review='Map captured later; original log embeds exactly this identity.')
            self.verify(pin, root, policy, target, raw)
            text = (root / 'build.log').read_text().replace(pin['fingerprint'], '0' * 64)
            (root / 'build.log').write_text(text); pin['files']['build.log'] = i.a.shards.digest(root / 'build.log')
            with self.assertRaises(ValueError): self.verify(pin, root, policy, target, raw)

    def test_hidden_overrides_noncanonical_commands_and_changed_configuration_fail(self):
        for change in ('override', 'replay', 'configuration', 'selectors', 'destination', 'sdk', 'terminal'):
            with self.subTest(change=change), tempfile.TemporaryDirectory() as tmp:
                root = Path(tmp).resolve(); pin, policy, target, raw = self.fixture(root)
                text = (root / 'build.log').read_text()
                if change == 'override': text = text.replace('CODE_SIGN_IDENTITY=-', 'CODE_SIGN_IDENTITY=- SWIFT_ACTIVE_COMPILATION_CONDITIONS=OTHER')
                if change == 'replay': text = text.replace(' -- test ', ' -- test-without-building ')
                if change == 'configuration': pin['configuration'] = 'Debug'
                if change == 'selectors': pin['selectors'] = ['merianTests/Other/check']
                if change == 'destination': pin['destination'] = 'platform=iOS Simulator'
                if change == 'sdk': text = text.replace('iphonesimulator27.2', 'iphoneos27.2')
                if change == 'terminal': text = text.replace('** TEST SUCCEEDED **', '')
                (root / 'build.log').write_text(text); pin['files']['build.log'] = i.a.shards.digest(root / 'build.log')
                with self.assertRaises(ValueError): self.verify(pin, root, policy, target, raw)

    def test_changed_original_bundle_or_exports_fail(self):
        for change in ('bundle', 'export', 'inventory', 'unpin'):
            with self.subTest(change=change), tempfile.TemporaryDirectory() as tmp:
                root = Path(tmp).resolve(); pin, policy, target, raw = self.fixture(root)
                if change == 'bundle': (root / 'local-ios/result.xcresult/data').write_bytes(b'changed')
                if change == 'export': raw['summary']['passedTests'] = 0
                if change == 'inventory': pin['inventory']['expanded_cases'] += 1
                if change == 'unpin': del pin['files']['before.json']
                with self.assertRaises(ValueError): self.verify(pin, root, policy, target, raw)

    def test_failed_method_cannot_receive_credit(self):
        with tempfile.TemporaryDirectory() as tmp:
            root = Path(tmp).resolve(); pin, policy, target, raw = self.fixture(root, failed=True)
            with self.assertRaises(ValueError): self.verify(pin, root, policy, target, raw)

    def test_native_behavior_change_requires_new_execution(self):
        with tempfile.TemporaryDirectory() as tmp:
            root = Path(tmp).resolve(); pin, policy, target, raw = self.fixture(root)
            target['apps/ios/test.swift']['object'] = 'f' * 40
            with self.assertRaises(ValueError): self.verify(pin, root, policy, target, raw)

    def test_every_changed_path_requires_passed_exact_method(self):
        delta = [{'path': 'apps/ios/test.swift'}]
        mapping = {'change_coverage': {'apps/ios/test.swift': [{'run': 'r', 'method': 'm'}]}}
        i.validate_mapping(mapping, delta, {'r': {'m'}})
        for bad in ({}, {'other': mapping['change_coverage']['apps/ios/test.swift']},
                    {'apps/ios/test.swift': []}, {'apps/ios/test.swift': [{'run': 'r', 'method': 'missing'}]}):
            with self.assertRaises(ValueError): i.validate_mapping({'change_coverage': bad}, delta, {'r': {'m'}})

    def test_nonempty_pending_review_never_qualifies(self):
        for record in ({'review': 'Pending review', 'review_state': 'approved'},
                       {'review': 'Reviewed rationale'}, {'review': 'Reviewed rationale', 'review_state': 'pending'}):
            with self.subTest(record=record), self.assertRaises(ValueError): i.approved([record])
        i.approved([{'review': 'Compared exact source objects.', 'review_state': 'approved'}])

    def test_layered_coverage_requires_fresh_exact_async_ui_run(self):
        ui = ['apps/ios/Merian/App/UITesting/UITestSeedCoordinator+IdentificationHistory.swift',
              'apps/ios/MerianUITests/IdentificationHistoryUITests.swift',
              'apps/ios/Merian/Features/Insights/History/README.md', '.github/workflows/ios-build-and-test.yml']
        method = 'merianUITests/IdentificationHistoryUITests/testImportedSavedHistoryOpensAsynchronouslyAndPreservesSelectionUndo'
        retained = {p: {'object': 'old'} for p in ui}
        final = {p: {'object': 'new'} for p in ui}
        final['scripts/config/ios-runtime-audit.json'] = {'object': 'audit'}
        pin = dict(product_source='final', retained_product_source='retained', product_paths=['apps/ios', '.github/workflows/ios-build-and-test.yml'], fresh_ui_run='fresh',
                   evidence_root='fixture', runs=[dict(id='fresh', configuration='Debug', source_kind='before_after_complete_map', snapshot='before.json')],
                   change_coverage={p: [dict(run='fresh', method=method)] for p in ui})
        runs = [dict(id='fresh', source=dict(applicability_source='final'), accepted_methods=[method]),
                dict(id='old', source=dict(applicability_source='retained'), accepted_methods=[method])]
        for change in ('none', 'old_ref', 'old_source', 'configuration', 'scoped', 'missing_method', 'extra_input', 'missing_audit', 'audit_owner'):
            with self.subTest(change=change):
                p, r, end = copy.deepcopy(pin), copy.deepcopy(runs), copy.deepcopy(final)
                if change == 'old_ref': p['change_coverage'][ui[0]][0]['run'] = 'old'
                if change == 'old_source': r[0]['source']['applicability_source'] = 'retained'
                if change == 'configuration': p['runs'][0]['configuration'] = 'HistoryTesting'
                if change == 'scoped': p['runs'][0]['source_kind'] = 'log_bound_complete_map'
                if change == 'missing_method': r[0]['accepted_methods'] = []
                if change == 'extra_input': end['apps/ios/Other.swift'] = {'object': 'unexpected'}
                audit = {'ui': [dict(selector=method, suite_names=['IdentificationHistoryUITests'], owner='apps/ios/MerianUITests/IdentificationHistoryUITests.swift')]}
                if change == 'missing_audit': audit['ui'] = []
                if change == 'audit_owner': audit['ui'][0]['owner'] = 'wrong.swift'
                with patch.object(i.a.recovery, 'git', return_value=i.json.dumps(audit).encode()), \
                     patch.object(i.a, 'tree_entries', side_effect=lambda sha: end if sha == 'final' else retained), \
                     patch.object(i.f, 'evidence_root', return_value=Path('/fixture')), \
                     patch.object(i.f, 'file_at', return_value=Path('/fixture/before.json')), \
                     patch.object(i.a.shards, 'read_json', return_value={'entries': {'scripts/config/ios-runtime-audit.json': {'object': 'audit'}}}):
                    if change == 'none': i.verify_layered_coverage(p, r)
                    else:
                        with self.assertRaises(ValueError): i.verify_layered_coverage(p, r)

    def test_documentation_equivalence_is_exact_and_not_a_source_exception(self):
        for change in ('none', 'kind', 'rationale', 'object', 'extra_readme', 'swift', 'build_input', 'workflow', 'workflow_extra'):
            with self.subTest(change=change), tempfile.TemporaryDirectory() as tmp:
                root = Path(tmp).resolve(); pin, policy, _, raw = self.fixture(root)
                path = 'apps/ios/Merian/App/README.md'
                if change == 'extra_readme': path = 'apps/ios/Other/README.md'
                if change == 'swift': path = 'apps/ios/Other.swift'
                if change.startswith('workflow'):
                    path = '.github/workflows/ios-build-and-test.yml'
                    policy['product_paths'].append(path)
                value = b'old documentation'
                oid = i.hashlib.sha1(b'blob ' + str(len(value)).encode() + b'\0' + value).hexdigest()
                snapshot = i.a.shards.read_json(root / 'before.json')
                snapshot['entries'][path] = dict(mode='100644', type='blob', object=oid, sha256=i.a.recovery.sha256(value))
                old_fp = pin['fingerprint']; pin['fingerprint'] = i.f.fingerprint(snapshot['entries'])
                snapshot['fingerprint'] = pin['fingerprint']
                for name in ('before.json', 'after.json'):
                    i.a.shards.write_json(root / name, snapshot); pin['files'][name] = i.a.shards.digest(root / name)
                log = (root / 'build.log').read_text().replace(old_fp, pin['fingerprint'])
                (root / 'build.log').write_text(log)
                compiled = {p: {k:v for k,v in e.items() if k!='sha256'} for p,e in snapshot['entries'].items()}
                final = copy.deepcopy(compiled); final[path]['object'] = 'f' * 40
                delta = dict(path=path, before=compiled[path], after=final[path], compiled_file='witness',
                             kind='documentation_only', review='Reviewed exact documentation correction.', review_state='approved')
                if change.startswith('workflow'): delta['kind'] = 'release_seed_denylist_only'
                if change == 'kind': delta['kind'] = 'runtime'
                if change == 'rationale': delta['review'] = ''
                if change == 'object': delta['after'] = dict(final[path], object='e' * 40)
                pin['product_delta'] = [delta]; (root / 'witness').write_bytes(value)
                def git(*args):
                    if args[1].endswith(':.github/workflows/ios-build-and-test.yml'):
                        marker = b'            "-seedIdentificationHistoryAsyncImport" \\\n'
                        return marker + value + (b' extra control' if change == 'workflow_extra' else b'')
                    if args[1].endswith(':project.yml'):
                        return b'' if change == 'build_input' else b'- path: apps/ios/Merian\n        excludes:\n          - "**/*.md"'
                    return b'new documentation'
                with patch.object(i.a, 'tree_entries', side_effect=lambda sha: compiled if sha==pin['head'] else final), \
                     patch.object(i.a.recovery, 'git', side_effect=git):
                    if change in ('none', 'workflow'): i.verify_source(pin, root, log, policy)
                    else:
                        with self.assertRaises(ValueError): i.verify_source(pin, root, log, policy)

    def test_evidence_directory_cannot_escape_or_follow_link(self):
        with tempfile.TemporaryDirectory() as tmp:
            root = Path(tmp).resolve(); (root / 'valid').mkdir(); (root / 'link').symlink_to(root / 'valid')
            self.assertEqual(i.directory_at(root, 'valid'), root / 'valid')
            for name in ('../escape', str(root), 'link', 'missing'):
                with self.assertRaises(ValueError): i.directory_at(root, name)


if __name__ == '__main__':
    unittest.main()
