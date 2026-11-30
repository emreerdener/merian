#!/usr/bin/env python3
"""Additive incident acceptance over a frozen, already reviewed native baseline.

Dirty local builds remain dirty evidence. Original failures remain failures.
No result here authorizes publication, deployment, or a device operation.
"""
import hashlib
import importlib.util
import json
from pathlib import Path
import re
import shlex
import tempfile

spec = importlib.util.spec_from_file_location('followups', Path(__file__).with_name('ios-consolidation-followups.py'))
f = importlib.util.module_from_spec(spec)
spec.loader.exec_module(f)
a, require = f.a, f.require


def owned(entries, paths):
    return {p: e for p, e in entries.items() if any(p == o or p.startswith(o.rstrip('/') + '/') for o in paths)}


def directory_at(root, relative):
    path = Path(relative)
    require(not path.is_absolute() and '..' not in path.parts and str(path) not in ('', '.'), 'Unsafe evidence directory')
    result = root / path
    require(result.resolve() == result.absolute() and result.is_dir(), 'Missing or linked evidence directory')
    return result


def frozen_policy(pin):
    raw = a.recovery.git('show', pin['policy_source'] + ':' + f.POLICY)
    require(a.recovery.sha256(raw) == pin['policy_sha256'], 'Frozen incident baseline policy changed')
    policy = json.loads(raw)
    require(not policy.get('incident_successor') and policy['successor_followups']['product_source'] == pin['prior_product_source'],
            'Incident baseline is not the reviewed predecessor')
    return policy


def approved(records):
    require(all(r.get('review_state') == 'approved' and isinstance(r.get('review'), str)
                and r['review'].strip() and 'pending' not in r['review'].lower() for r in records),
            'Incident applicability review is not approved')


def verify_source(pin, root, log, policy):
    approved(pin['compiled_delta'] + pin['product_delta'])
    snapshot = a.shards.read_json(f.file_at(root, pin['snapshot']))
    require(snapshot['head'] == pin['head'] and snapshot['source_state'] == 'dirty'
            and snapshot['fingerprint'] == pin['fingerprint'], 'Dirty compiled source identity changed')
    entries = snapshot['entries']
    require(isinstance(entries, dict) and entries, 'Empty compiled source map')
    for path, entry in entries.items():
        require(isinstance(path, str) and path and not Path(path).is_absolute()
                and '..' not in Path(path).parts and not any(c in path for c in '\t\r\n'), 'Invalid compiled path')
        require(set(entry) == {'mode', 'type', 'object', 'sha256'}
                and (entry['mode'], entry['type']) in {('100644', 'blob'), ('100755', 'blob'), ('120000', 'blob')}
                and re.fullmatch(r'[a-f0-9]{40}', entry['object'])
                and re.fullmatch(r'[a-f0-9]{64}', entry['sha256']), 'Invalid compiled entry')
    require(f.fingerprint(entries) == pin['fingerprint'], 'Incomplete or changed compiled source map')
    compiled = {p: {k: v for k, v in e.items() if k != 'sha256'} for p, e in entries.items()}
    # Review every dirty add/delete/mode/object change, including inputs outside
    # the product subset. A re-pinned truncated map is an unreviewed deletion.
    f.validate_applicability(a.tree_entries(pin['head']), compiled, pin['compiled_delta'])
    if pin['source_kind'] == 'before_after_complete_map':
        after_snapshot = a.shards.read_json(f.file_at(root, pin['snapshot_after']))
        require(all(snapshot[k] == after_snapshot.get(k) for k in ('head', 'source_state', 'fingerprint', 'entries')),
                'Source changed during execution')
    else:
        require(pin['source_kind'] == 'log_bound_complete_map' and pin['map_capture_review'].strip(),
                'Unreviewed compiled-map provenance')
    marker = f"Embedded iOS build provenance: revision={pin['head']} fingerprint={pin['fingerprint']} state=dirty"
    require(marker in log, 'Original build did not embed this complete source identity')
    source = pin['applicability_source']
    require(source in (policy['incident_successor']['retained_product_source'],
                       policy['incident_successor']['product_source']), 'Unknown run applicability source')
    target = a.tree_entries(source)
    before, after = owned(entries, policy['product_paths']), owned(target, policy['product_paths'])
    before = {p: {k: v for k, v in e.items() if k != 'sha256'} for p, e in before.items()}
    f.validate_applicability(before, after, pin['product_delta'])
    # Only exact reviewed nonruntime deltas may differ from compiled inputs.
    # Runtime and test changes require their own executed applicability layer.
    for delta in pin['product_delta']:
        path = delta['path']
        if path == '.github/workflows/ios-build-and-test.yml':
            require(delta['kind'] == 'release_seed_denylist_only'
                    and delta['before']['mode'] == delta['after']['mode'] == '100644'
                    and delta['before']['type'] == delta['after']['type'] == 'blob', 'Invalid Release seed applicability')
            old_workflow = f.file_at(root, delta['compiled_file']).read_bytes()
            new_workflow = a.recovery.git('show', source + ':' + path)
            marker = b'            "-seedIdentificationHistoryAsyncImport" \\\n'
            require(new_workflow.count(marker) == 1 and new_workflow.replace(marker, b'') == old_workflow
                    and hashlib.sha1(b'blob ' + str(len(old_workflow)).encode() + b'\0' + old_workflow).hexdigest() == delta['before']['object']
                    and a.recovery.sha256(old_workflow) == entries[path]['sha256'], 'Release seed change exceeded exact insertion')
            continue
        documentation = path in {
            'apps/ios/Merian/App/README.md',
            'apps/ios/Merian/Features/Insights/README.md',
            'apps/ios/Merian/Features/Insights/History/README.md',
        }
        require((path.endswith('.swift') or documentation)
                and delta['before']['mode'] == delta['after']['mode'] == '100644'
                and delta['before']['type'] == delta['after']['type'] == 'blob', 'Non-comment compiled native delta')
        value = f.file_at(root, delta['compiled_file']).read_bytes()
        oid = hashlib.sha1(b'blob ' + str(len(value)).encode() + b'\0' + value).hexdigest()
        require(oid == delta['before']['object'] and a.recovery.sha256(value) == entries[path]['sha256'],
                'Compiled comment witness changed')
        current = a.recovery.git('show', source + ':' + path)
        if documentation:
            require(delta['kind'] == 'documentation_only', 'Invalid documentation applicability kind')
            project = a.recovery.git('show', source + ':project.yml')
            generated = a.recovery.git('show', source + ':merian.xcodeproj/project.pbxproj')
            require(b'- path: apps/ios/Merian\n        excludes:\n          - "**/*.md"' in project
                    and b'README.md' not in generated, 'Documentation became a build input')
            continue
        require(delta['kind'] == 'exact_comment_only', 'Invalid Swift applicability kind')
        old = b'/// Live History assembly for explicitly enabled test builds. Ordinary releases stay inert.'
        new = b'/// Live History assembly for validated normal-OAuth Release/test builds and scoped qualification builds.'
        require(path.endswith('/PreparedHistoryReanalysisComposition.swift') and value.count(old) == 1
                and value.replace(old, new) == current, 'Compiled native behavior differs from candidate')
    return {'head': pin['head'], 'state': 'dirty', 'fingerprint': pin['fingerprint'],
            'source_kind': pin['source_kind'], 'complete_map_entries': len(entries),
            'applicability_source': source, 'reviewed_nonruntime_delta': pin['product_delta']}


def verify_run(pin, root, policy):
    require(pin['files'] and all(a.shards.digest(f.file_at(root, path)) == digest for path, digest in pin['files'].items()),
            'Pinned incident evidence changed')
    required_files = {pin[k] for k in ('snapshot', 'log', 'summary', 'tests')}
    if pin['source_kind'] == 'before_after_complete_map': required_files.add(pin['snapshot_after'])
    require(required_files <= pin['files'].keys(), 'Unpinned incident evidence')
    log = f.file_at(root, pin['log']).read_text()
    require(pin['configuration'] in ('Debug', 'HistoryTesting'), 'Unreviewed native configuration')
    require(re.fullmatch(r'id=[A-Fa-f0-9-]{36}', pin['destination']), 'Ambiguous native destination')
    args = ['test', '-configuration', pin['configuration'], '-destination', pin['destination'],
            '-parallel-testing-enabled', 'NO'] + ['-only-testing:' + s for s in pin['selectors']]
    command = ['python3', 'scripts/local-ios-build.py', 'run', 'simulator', '--', *args]
    require(shlex.split(log.splitlines()[0]) == command, 'Noncanonical managed native invocation')
    lines = [line for line in log.splitlines() if line.startswith('    /Applications/Xcode.app/Contents/Developer/usr/bin/xcodebuild ')]
    require(len(lines) == 1, 'Ambiguous native build command')
    invocation = shlex.split(lines[0])
    require(invocation[invocation.index('test'):] == args + ['CODE_SIGNING_ALLOWED=YES', 'CODE_SIGN_IDENTITY=-'],
            'Hidden build override or changed selector/configuration')
    require('SDKROOT = iphonesimulator27.2' in log, 'Unexpected native SDK')
    source = verify_source(pin, root, log, policy)
    bundle = directory_at(root, pin['bundle'])
    require(bundle.parent == root / 'local-ios' and ('Result bundle: ' + str(bundle) + '\n') in log
            and invocation[invocation.index('-resultBundlePath') + 1] == str(bundle), 'XCResult/log binding mismatch')
    require(a.bundle_digest(bundle) == pin['bundle_sha256'], 'Original incident XCResult changed')
    with tempfile.TemporaryDirectory() as tmp:
        raw = a.extract(bundle, Path(tmp))
    require(all(raw[k] == a.shards.read_json(f.file_at(root, pin[k])) for k in ('summary', 'tests')),
            'Original incident XCResult/export mismatch')
    inventory = f.inventory(raw['summary'], raw['tests'], pin['selectors'])
    require(inventory == pin['inventory'] and inventory['device']['deviceId'].lower() == pin['destination'][3:].lower(),
            'Incident method, parameter or device inventory changed')
    failed = [m for m, status in inventory['methods'].items() if status == 'Failed']
    require(type(pin['exit_code']) is int and (pin['exit_code'] == 0) == (not failed), 'Original failure disposition changed')
    require(('** TEST SUCCEEDED **' if not failed else '** TEST FAILED **') in log, 'Missing terminal native outcome')
    approved([pin])
    accepted = pin['accepted_methods']
    require(accepted and len(set(accepted)) == len(accepted) and all(inventory['methods'].get(m) == 'Passed' for m in accepted)
            and pin['review'].strip(), 'Missing, failed or unreviewed incident coverage')
    return {'id': pin['id'], 'source': source, 'inventory': inventory, 'accepted_methods': accepted,
            'original_failed_methods': failed}


def validate_mapping(pin, delta, available):
    require(set(pin['change_coverage']) == {r['path'] for r in delta}, 'Incomplete incident change coverage')
    for path, refs in pin['change_coverage'].items():
        require(refs and len(refs) == len({(r['run'], r['method']) for r in refs}), 'Missing or duplicate incident method mapping')
        for ref in refs:
            require(ref['method'] in available.get(ref['run'], set()), 'Incident path references unaccepted method: ' + path)


def verify_layered_coverage(pin, runs):
    final = a.tree_entries(pin['product_source'])
    retained = a.tree_entries(pin['retained_product_source'])
    fresh = next((r for r in runs if r['id'] == pin['fresh_ui_run']), None)
    require(fresh is not None, 'Missing fresh UI evidence')
    definition = next(r for r in pin['runs'] if r['id'] == pin['fresh_ui_run'])
    method = 'merianUITests/IdentificationHistoryUITests/testImportedSavedHistoryOpensAsynchronouslyAndPreservesSelectionUndo'
    require(definition['configuration'] == 'Debug' and definition['source_kind'] == 'before_after_complete_map'
            and fresh['source']['applicability_source'] == pin['product_source']
            and method in fresh['accepted_methods'], 'Fresh asynchronous UI coverage incomplete')
    ui_paths = {
        'apps/ios/Merian/App/UITesting/UITestSeedCoordinator+IdentificationHistory.swift',
        'apps/ios/MerianUITests/IdentificationHistoryUITests.swift',
        'apps/ios/Merian/Features/Insights/History/README.md',
        '.github/workflows/ios-build-and-test.yml',
    }
    changed = {p for p in retained.keys() | final.keys()
               if retained.get(p) != final.get(p) and any(p == o or p.startswith(o.rstrip('/') + '/') for o in pin['product_paths'])}
    require(changed == ui_paths, 'Unreviewed product change after retained incident checks')
    audit_path = 'scripts/config/ios-runtime-audit.json'
    snapshot = a.shards.read_json(f.file_at(f.evidence_root(pin['evidence_root']), definition['snapshot']))
    compiled_audit = snapshot['entries'].get(audit_path, {})
    require({k: v for k, v in compiled_audit.items() if k != 'sha256'} == final.get(audit_path),
            'Fresh UI audit selector differs from final candidate')
    audit = json.loads(a.recovery.git('show', pin['product_source'] + ':' + audit_path))
    selected = [item for item in audit['ui'] if item.get('selector') == method]
    require(selected == [{'selector': method, 'suite_names': ['IdentificationHistoryUITests'],
                          'owner': 'apps/ios/MerianUITests/IdentificationHistoryUITests.swift'}],
            'Async History selector missing or changed in audit manifest')
    sources = {r['id']: a.tree_entries(r['source']['applicability_source']) for r in runs}
    for path, refs in pin['change_coverage'].items():
        for ref in refs:
            require(sources[ref['run']].get(path) == final.get(path), 'Coverage predates changed product input: ' + path)
            if path in ui_paths:
                require(ref['run'] == fresh['id'], 'Retained run cannot qualify fresh UI input')


def verify(policy, directory, candidate):
    pin = policy['incident_successor']
    require(pin.get('schema_version') == 1, 'Unknown incident acceptance contract')
    approved(pin['reviewed_delta'])
    frozen = frozen_policy(pin)
    require(policy['successor_followups'] == frozen['successor_followups']
            and policy['focused_recovery'] == frozen['focused_recovery'], 'Historical acceptance was rewritten')
    baseline = f.verify(frozen, directory, {'source_sha': pin['prior_product_source']})
    require(a.product_tree(policy, candidate['source_sha']) == a.product_tree(policy, pin['product_source']),
            'Unvalidated native product after incident checks')
    require(a.product_tree(policy, pin['prior_product_source']) == a.product_tree(policy, pin['native_baseline']['source_sha']),
            'Successful native baseline differs from historical product')
    f.validate_applicability(owned(a.tree_entries(pin['prior_product_source']), policy['product_paths']),
                             owned(a.tree_entries(pin['product_source']), policy['product_paths']), pin['reviewed_delta'])
    root = f.evidence_root(pin['evidence_root'])
    source = directory_at(root, pin['native_baseline_directory'])
    native = a.module('baseline', 'ios-native-baseline.py')
    with tempfile.TemporaryDirectory() as scratch:
        coverage = native.verify(pin['native_baseline'], source, Path(scratch) / 'verified')
    runs = [verify_run(run, root, policy) for run in pin['runs']]
    require(len({r['id'] for r in runs}) == len(runs), 'Duplicate incident run')
    available = {r['id']: set(r['accepted_methods']) for r in runs}
    validate_mapping(pin, pin['reviewed_delta'], available)
    verify_layered_coverage({**pin, 'product_paths': policy['product_paths']}, runs)
    union = sorted({m for methods in available.values() for m in methods})
    require(union == pin['required_methods'], 'Incomplete incident regression coverage')
    require(all(m in union for r in runs for m in r['original_failed_methods']), 'Unrecovered incident regression failure')
    return {'historical_baseline': baseline, 'successful_native_baseline': coverage,
            'incident_runs': runs, 'methods': sorted(set(baseline['methods']) | set(union)),
            'product_source': pin['product_source'], 'verifier_source': candidate['source_sha'],
            'dirty_execution_relabelled_clean': False, 'original_failures_preserved': True}


def journey_applicability(policy, record, candidate):
    pin = policy['incident_successor']
    frozen = frozen_policy(pin)
    before = owned(a.tree_entries(pin['prior_product_source']), record['owned_paths'])
    original = owned(a.tree_entries(record['source_sha']), record['owned_paths'])
    if original != before:
        f.journey_applicability(frozen, record, pin['prior_product_source'])
    require(a.product_tree(policy, candidate) == a.product_tree(policy, pin['product_source']), 'Journey candidate product changed')
    after = owned(a.tree_entries(pin['product_source']), record['owned_paths'])
    delta = [r for r in pin['reviewed_delta'] if r['path'] in before.keys() | after.keys()]
    f.validate_applicability(before, after, delta)
    available = {r['id']: set(r['accepted_methods']) for r in pin['runs']}
    validate_mapping({'change_coverage': {r['path']: pin['change_coverage'][r['path']] for r in delta}}, delta, available)
