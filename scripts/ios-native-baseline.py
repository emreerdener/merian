#!/usr/bin/env python3
"""Recompute a pinned, successful native baseline from original Actions artifacts.

This read-only evidence route does not rerun native tests or grant release authority.
The original failed/retry recovery route remains in ios-evidence-recovery.py.
"""
import importlib.util
import argparse
from pathlib import Path
import re
import tempfile

spec = importlib.util.spec_from_file_location('recovery', Path(__file__).with_name('ios-evidence-recovery.py'))
r = importlib.util.module_from_spec(spec)
spec.loader.exec_module(r)
require, shards = r.require, r.shards


def artifact_roles(pin):
    run, attempt = pin['run_id'], pin['attempt']
    require(type(run) is int and run > 0 and type(attempt) is int and attempt == 1,
            'Only a complete original successful attempt is supported')
    roles = {f'ios-unit-shard-{run}-build-{attempt}-attempt-{attempt}-{i}': f'shards/ios-unit-shard-{run}-build-{attempt}-attempt-{attempt}-{i}' for i in range(16)}
    roles.update({f'ios-unit-{role}-{run}-attempt-{attempt}': role for role in ('plan', 'requalification')})
    return roles


def validate_metadata(pin, run, jobs, artifacts):
    require(run['id'] == pin['run_id'] and run['head_sha'] == pin['source_sha']
            and run['run_attempt'] == pin['attempt'] and run['status'] == 'completed'
            and run['conclusion'] == 'success' and run['path'] == '.github/workflows/ios-build-and-test.yml'
            and run['event'] in ('push', 'workflow_dispatch'),
            'Baseline is not the pinned complete successful native run')
    require(jobs['total_count'] == len(jobs['jobs']) and jobs['jobs'], 'Incomplete baseline job inventory')
    native = {}
    for job in jobs['jobs']:
        require(job['run_id'] == pin['run_id'] and job['head_sha'] == pin['source_sha']
                and job['run_attempt'] == pin['attempt'] and job['status'] == 'completed'
                and job['conclusion'] == 'success', 'Failed, stale or skipped baseline job')
        match = re.fullmatch(r'iOS unit shard ([0-9]+)', job['name'])
        if match:
            index = int(match[1])
            require(index not in native, 'Duplicate baseline shard job')
            native[index] = job
    require(set(native) == set(range(16)), 'Incomplete baseline shard jobs')
    roles = artifact_roles(pin)
    expected = roles.keys() | {pin['products_artifact']['name']}
    selected = [a for a in artifacts if a['name'] in expected]
    require(len(selected) == len(expected) and {a['name'] for a in selected} == expected
            and len({a['id'] for a in selected}) == len(selected), 'Missing or duplicate baseline artifact')
    pins = {a['name']: a for a in pin['artifacts'] + [pin['products_artifact']]}
    require(set(pins) == expected and len(pins) == len(pin['artifacts']) + 1, 'Incomplete baseline artifact pins')
    for a in selected:
        require(not a['expired'] and a['workflow_run']['id'] == pin['run_id']
                and a['workflow_run']['head_sha'] == pin['source_sha'], 'Expired or foreign baseline artifact')
        require(all(a[k] == pins[a['name']][k] for k in ('id', 'name', 'digest', 'size_in_bytes'))
                and re.fullmatch(r'sha256:[a-f0-9]{64}', a['digest'])
                and type(a['size_in_bytes']) is int and a['size_in_bytes'] > 0, 'Baseline artifact pin mismatch')
    return [a for a in selected if a['name'] in roles]


def collect(pin, directory, client):
    directory = Path(directory)
    require(not directory.exists(), 'Baseline collection must be new')
    run = client.json(f"/actions/runs/{pin['run_id']}")
    jobs = client.listing(f"/actions/runs/{pin['run_id']}/attempts/{pin['attempt']}/jobs", 'jobs')
    artifacts = client.listing(f"/actions/runs/{pin['run_id']}/artifacts", 'artifacts')['artifacts']
    selected = validate_metadata(pin, run, jobs, artifacts)
    roles = artifact_roles(pin)
    (directory / 'archives').mkdir(parents=True)
    for a in selected:
        raw = client.bytes(f"/actions/artifacts/{a['id']}/zip")
        require(len(raw) == a['size_in_bytes'] and 'sha256:' + r.sha256(raw) == a['digest'], 'Baseline archive bytes changed')
        (directory / 'archives' / f"{a['id']}.zip").write_bytes(raw)
        r.safe_unzip(raw, directory / roles[a['name']])
    shards.write_json(directory / 'metadata.json', {'run': run, 'jobs': jobs, 'artifacts': artifacts})


def verify(pin, directory, output):
    directory, output = Path(directory), Path(output)
    require(not directory.is_symlink() and directory.resolve() == directory.absolute()
            and not any(p.is_symlink() for p in directory.rglob('*')), 'Linked baseline evidence')
    metadata = shards.read_json(directory / 'metadata.json')
    require(set(metadata) == {'run', 'jobs', 'artifacts'}, 'Unexpected baseline metadata fields')
    selected = validate_metadata(pin, **metadata)
    roles = artifact_roles(pin)
    require({p.name for p in (directory / 'archives').iterdir()} == {f"{a['id']}.zip" for a in selected},
            'Missing or extra retained baseline archive')
    for a in selected:
        raw = (directory / 'archives' / f"{a['id']}.zip").read_bytes()
        require(len(raw) == a['size_in_bytes'] and 'sha256:' + r.sha256(raw) == a['digest'], 'Changed retained baseline archive')
        destination = directory / roles[a['name']]
        with tempfile.TemporaryDirectory() as scratch:
            extracted = Path(scratch) / 'original'
            r.safe_unzip(raw, extracted)
            def files(root):
                return {p.relative_to(root).as_posix(): shards.digest(p) for p in root.rglob('*') if p.is_file()}
            require(files(extracted) == files(destination), 'Changed extracted baseline evidence')
    context = {'source_sha': pin['source_sha'], 'run_id': str(pin['run_id']),
               'run_attempt': str(pin['attempt']), 'build_attempt': str(pin['attempt']),
               'plan_sha256': pin['plan_sha256'], 'artifact_ids': {
                   role: str(next(a['id'] for a in pin['artifacts'] if roles[a['name']] == role))
                   for role in ('plan', 'requalification')}}
    context['artifact_ids']['products'] = str(pin['products_artifact']['id'])
    plan = shards.load_plan(directory / 'plan/ios-unit-plan.json', require_workspace=False, context=context)
    require(plan['products_sha256'] == pin['products_sha256'], 'Baseline compiled product mismatch')
    executions, failures = shards.selected_executions(plan, directory / 'shards', context=context)
    require(len(executions) == 16 and not failures, 'Baseline is not a complete original passing attempt')
    require(not output.exists(), 'Baseline verification output must be new')
    shards.write_aggregate(plan, executions, failures, output, directory / 'requalification', context=context)
    coverage = shards.read_json(output / 'coverage.json')
    require(coverage['methods'] == pin['methods'] and coverage['compiled_methods'] == pin['compiled_methods'],
            'Baseline compiled inventory changed')
    return coverage


def verification_report(identity, pin, coverage):
    return {'verifier': identity, 'baseline_source': pin['source_sha'], 'baseline_run': pin['run_id'],
            'methods': coverage['methods'],
            'products_archive_verification': 'API metadata and plan/receipt digest binding; archive bytes not downloaded',
            'new_native_execution': False, 'release_authority': False}


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--directory', type=Path, required=True)
    parser.add_argument('--output', type=Path, required=True)
    args = parser.parse_args()
    policy = shards.read_json(r.POLICY)
    identity = r.verifier_identity()
    pin = policy['incident_successor']['native_baseline']
    collect(pin, args.directory, r.GitHub(policy['repository']))
    coverage = verify(pin, args.directory, args.output)
    require(r.verifier_identity() == identity, 'Baseline verifier source changed')
    shards.write_json(args.output / 'baseline-verifier.json', verification_report(identity, pin, coverage))


if __name__ == '__main__':
    main()
