"""Hosted, source-bound V4 observation. No restart, clear, or dispatch capability."""
import argparse
import ast
import datetime
import hashlib
import importlib.util
import json
import os
from pathlib import Path
import re
import signal
import subprocess
import time
import urllib.request

HERE = Path(__file__).resolve().parent
ROOT = HERE.parents[3]
TARGET = 'qlarqavoqhkuwzmevrmf'
REPOSITORY = 'emreerdener/merian'
API = 'https://api.supabase.com/v1/projects/' + TARGET
GITHUB = 'https://api.github.com/repos/' + REPOSITORY
WORKFLOW = '.github/workflows/private-evidence-recovery-observation.yml'
READINESS_WORKFLOW = '.github/workflows/private-evidence-observer-readiness.yml'


def load(name):
    spec = importlib.util.spec_from_file_location(name, HERE / (name + '.py'))
    module = importlib.util.module_from_spec(spec)
    spec.loader.exec_module(module)
    return module


protocol = load('observation_protocol')
p = protocol.receipt
need = p.need
CONTRACT = json.loads((HERE / 'runtime-contract.json').read_text())


def digest(raw):
    return hashlib.sha256(raw).hexdigest()


def now():
    return datetime.datetime.now(datetime.timezone.utc).isoformat()


def save(directory, name, value):
    # Evidence is exclusively created, flushed, and contains safe projections only.
    directory.mkdir(mode=0o700, parents=True, exist_ok=True)
    with (directory / name).open('x') as file:
        json.dump(value, file, indent=2)
        file.write('\n')
        file.flush()
        os.fsync(file.fileno())


def code(error):
    allowed = set()
    for name in ('hosted.py', 'receipt.py', 'observation_protocol.py'):
        for node in ast.walk(ast.parse((HERE / name).read_text())):
            if isinstance(node, ast.Call) and len(node.args) > 1 and isinstance(node.args[1], ast.Constant):
                function = node.func.id if isinstance(node.func, ast.Name) else node.func.attr if isinstance(node.func, ast.Attribute) else None
                if function == 'need':
                    allowed.add(node.args[1].value)
    return str(error) if isinstance(error, p.Invalid) and str(error) in allowed else type(error).__name__


def json_request(url, token, *, limit=1048576):
    need(url.startswith(GITHUB + '/') or url.startswith(API + '/'), 'request_origin')
    request = urllib.request.Request(url, headers={'Authorization': 'Bearer ' + token, 'Accept': 'application/json'})
    with protocol.hard_window(45):
        with urllib.request.build_opener(protocol.reads.NoRedirect(), urllib.request.ProxyHandler({})).open(request, timeout=20) as response:
            raw = response.read(limit + 1)
    need(len(raw) <= limit, 'response_limit')
    return json.loads(raw)


def environment(env):
    need(env.get('GITHUB_REPOSITORY') == REPOSITORY and env.get('GITHUB_REF') == 'refs/heads/main'
         and env.get('GITHUB_EVENT_NAME') == 'workflow_dispatch'
         and env.get('GITHUB_RUN_ATTEMPT') == '1'
         and env.get('RUNNER_ENVIRONMENT') == 'github-hosted', 'hosted_main_first_attempt_required')
    source = env.get('GITHUB_SHA', '')
    need(re.fullmatch('[0-9a-f]{40}', source) is not None, 'source_identity')
    need(re.fullmatch('[1-9][0-9]*', env.get('GITHUB_RUN_ID', '')) is not None, 'run_identity')
    need(bool(env.get('SUPABASE_ACCESS_TOKEN')) and bool(env.get('GITHUB_TOKEN')), 'hosted_credentials_missing')
    mode=env.get('RECOVERY_OBSERVER_MODE','observe')
    need(mode in ('observe','readiness'),'observer_mode')
    return {'source': source, 'run': int(env['GITHUB_RUN_ID']), 'attempt': 1, 'target': TARGET, 'mode':mode}


def source_manifest():
    paths=[path for path in HERE.iterdir() if path.is_file() and path.suffix in ('.py','.sql','.json','.md')]
    paths += [ROOT/WORKFLOW,ROOT/READINESS_WORKFLOW, HERE.parent/'private_evidence_observation_contract_test.ts',
              ROOT/'services/supabase/functions/_tests/workflowSecurity.test.ts']
    return {str(path.relative_to(ROOT)):digest(path.read_bytes()) for path in sorted(paths)}


def first_dispatch(identity, listing):
    runs=listing.get('workflow_runs')
    need(type(listing.get('total_count')) is int and 0 < listing['total_count'] <= 100
         and isinstance(runs,list) and len(runs)==listing['total_count'],'dispatch_inventory')
    need(all(run.get('head_sha')==identity['source'] and run.get('path')==WORKFLOW
             and run.get('event')=='workflow_dispatch' for run in runs),'dispatch_inventory_identity')
    need(min(run['id'] for run in runs)==identity['run'],'later_dispatch_requires_new_packet')


def verify_source(identity, github, request=json_request):
    need(subprocess.check_output(['git', 'rev-parse', 'HEAD'], cwd=ROOT, text=True).strip() == identity['source'], 'checkout_identity')
    need(not subprocess.check_output(['git', 'status', '--porcelain'], cwd=ROOT, text=True).strip(), 'checkout_dirty')
    need(request(GITHUB + '/branches/main', github)['commit']['sha'] == identity['source'], 'main_changed')
    run = request(GITHUB + '/actions/runs/' + str(identity['run']), github)
    need(run['head_sha'] == identity['source'] and run['head_branch'] == 'main'
         and run['event'] == 'workflow_dispatch' and run['run_attempt'] == 1
         and run['path'] == (WORKFLOW if identity['mode']=='observe' else READINESS_WORKFLOW), 'workflow_identity')
    if identity['mode']=='observe':
        listing=request(GITHUB+'/actions/workflows/private-evidence-recovery-observation.yml/runs?event=workflow_dispatch&head_sha='+identity['source']+'&per_page=100',github)
        first_dispatch(identity,listing)


def verify_predecessor(identity, github, request=json_request, *, record=None):
    """Bind one successor to retained, terminal, unchanged predecessor artifacts.

    The checked-in record attests the reviewed artifact contents/private hashes;
    live metadata verifies their immutable identity, not a new human approval.
    """
    record = record or json.loads((HERE/'recovery-predecessor.json').read_text())
    need(record['schema']==1 and record['generation']==1 and record['target']==TARGET
         and record['attempt']==1 and type(record['run']) is int
         and record['run']<identity['run'] and record['source']!=identity['source']
         and re.fullmatch('[0-9a-f]{40}',record['source']) is not None,
         'predecessor_identity')
    need(record['failure']=='restart_wait_expired' and record['guardian_action']=='none'
         and record['guardian_reason']=='already_paused_unqualified', 'predecessor_disposition')
    run = request(GITHUB+'/actions/runs/'+str(record['run']),github)
    need(run['head_sha']==record['source'] and run['head_branch']=='main'
         and run['path']==WORKFLOW and run['event']=='workflow_dispatch'
         and run['run_attempt']==1 and run['status']=='completed'
         and run['conclusion']=='failure','predecessor_not_terminal')
    jobs = request(GITHUB+'/actions/runs/'+str(record['run'])+'/jobs?per_page=100',github)
    need(jobs['total_count']==len(jobs['jobs'])==2
         and {j['name']:j['conclusion'] for j in jobs['jobs']}=={'observe':'failure','guardian':'success'}
         and all(j['status']=='completed' and j['run_id']==record['run'] for j in jobs['jobs']),
         'predecessor_guardian_not_terminal')
    listing=request(GITHUB+'/actions/runs/'+str(record['run'])+'/artifacts?per_page=100',github)
    need(listing['total_count']==len(listing['artifacts'])==len(record['artifacts'])==3,
         'predecessor_artifact_inventory')
    actual=sorted(listing['artifacts'],key=lambda a:a['id'])
    for a,e in zip(actual,record['artifacts']):
        need({k:a[k] for k in ('id','name','digest','size_in_bytes')}==e
             and a['expired'] is False and 0<a['size_in_bytes']<=1048576,
             'predecessor_artifact_changed')
        wr=a['workflow_run']
        need(wr['id']==record['run'] and wr['head_sha']==record['source']
             and wr['head_branch']=='main'
             and wr['repository_id']==wr['head_repository_id']==1174814681,
             'predecessor_artifact_origin')
    # One successor across sources: a documentation change cannot mint retries.
    runs=request(GITHUB+'/actions/workflows/private-evidence-recovery-observation.yml/runs?event=workflow_dispatch&per_page=100',github)
    need(type(runs['total_count']) is int and runs['total_count']==len(runs['workflow_runs'])<=100
         and all(x['path']==WORKFLOW and x['event']=='workflow_dispatch' for x in runs['workflow_runs']),
         'successor_inventory')
    successors=[x for x in runs['workflow_runs'] if x['id']>record['run']]
    if identity['mode']=='readiness':
        need(not successors,'successor_already_dispatched')
    else:
        need(successors and min(x['id'] for x in successors)==identity['run'],
             'successor_already_dispatched')
    return {'generation':1,'run':record['run'],'source':record['source'],
            'record_sha256':digest(json.dumps(record,sort_keys=True).encode())}


def verify_runtime(token, github, request=json_request):
    # Observer SHA is deliberately distinct from the deployed application's SHA.
    deployment = request(GITHUB + '/actions/runs/' + str(CONTRACT['deployment_run']), github)
    need(deployment['head_sha'] == CONTRACT['deployed_source'] and deployment['event'] == 'push'
         and deployment['head_branch'] == 'main' and deployment['run_attempt'] == 1
         and deployment['path'] == '.github/workflows/deploy.yml'
         and deployment['status'] == 'completed' and deployment['conclusion'] == 'success', 'deployment_identity')
    url = API + '/functions/erase-observation-evidence'
    before = request(url, token)
    need({key:before.get(key) for key in CONTRACT['function']} == CONTRACT['function'], 'runtime_metadata')
    binary = urllib.request.Request(url + '/body', headers={'Authorization': 'Bearer ' + token})
    size = 0
    sha = hashlib.sha256()
    with protocol.hard_window(90):
        with urllib.request.build_opener(protocol.reads.NoRedirect(), urllib.request.ProxyHandler({})).open(binary, timeout=20) as response:
            while True:
                block = response.read(1048576)
                if not block:
                    break
                size += len(block)
                need(size <= CONTRACT['bundle']['bytes'], 'runtime_size')
                sha.update(block)
    need(size == CONTRACT['bundle']['bytes'] and sha.hexdigest() == CONTRACT['bundle']['returned_eszip_sha256'], 'runtime_bundle')
    need(request(url, token) == before, 'runtime_changed_during_read')
    inventory = protocol.reads.read(token,protocol.reads.inventory_sql(),'inventory',deadline=time.monotonic()+90,trace=[])[0]
    need(inventory['migration_count']==CONTRACT['migration_count'] and inventory['versions_md5']==CONTRACT['versions_md5'],'migration_inventory')


def catalog(value):
    result = {}
    for signature, row in value.items():
        fields = dict(row)
        body = fields.pop('body').encode()
        fields.update(body_md5=hashlib.md5(body).hexdigest(), body_sha256=digest(body))
        result[signature] = fields
    return result


def projection(state):
    pair = p.slot(state['worker'])
    return {'observed_at': state['observed_at'], 'enabled':state['worker']['enabled'],
            'admission':state['admission'], 'cron_active':state['cron_active'],
            'pending':pair is not None, 'slot_sha256':digest(json.dumps(pair).encode()),
            'last_result':state['worker']['last_result'],
            **{key:state[key] for key in ('ledger_md5','objects_md5','stage_md5','other_rollout_md5','cron_identity_md5')}}


def validate_state(state, enabled, baseline=None, *, heartbeat=True):
    worker = state['worker']
    need(worker.get('approved_project') == TARGET and worker.get('enabled') is enabled
         and state['admission'] is enabled and state['cron_active'] is enabled
         and state['cron_count'] == 1, 'control_state')
    p.health(state['health'], enabled)
    p.slot(worker)
    need(catalog(state['routines']) == CONTRACT['catalog'], 'routine_catalog')
    if baseline:
        for key in ('ledger_md5','objects_md5','stage_md5','other_rollout_md5','cron_identity_md5'):
            need(state[key] == baseline[key], 'accounting_or_control_drift')
    if enabled:
        need(worker['last_result'] == 'success' and worker['consecutive_failures'] == 0, 'worker_failure')
    if enabled and heartbeat:
        age = (p.timestamp(state['observed_at']) - p.timestamp(worker['last_success_at'])).total_seconds()
        need(0 <= age <= 180, 'heartbeat_stale')


def read_state(token, guard, trace):
    guard.check()
    rows = protocol.reads.read(token, protocol.reads.state_sql(), 'state',
                               deadline=guard.last[0]+90, trace=trace)
    guard.check()
    return rows[0]


def require_start_slot(state, identity):
    # Settle any old held pair under its separate packet before arming observation.
    # Reconciliation during the armed wait is not an authorized state transition.
    if identity['mode']=='observe':
        need(p.slot(state['worker']) is None, 'held_slot_requires_separate_recovery')


def prepare(directory, identity, token, github):
    verify_source(identity, github)
    predecessor=verify_predecessor(identity, github)
    verify_runtime(token, github)
    guard = protocol.Continuity()
    trace = []
    state = read_state(token, guard, trace)
    validate_state(state, False)
    require_start_slot(state, identity)
    initial = projection(state)
    # Held state remains deliberately unsettled. No response TTL assumption and
    # no receipt/UUID are exported. Reconciliation is a separate exact packet.
    intent = {'schema':1, **identity, 'created_at':now(), 'read_only':True,
              'purpose':'observe separately authorized restart; no restart authority',
              'deployed_source':CONTRACT['deployed_source'], 'baseline':initial,
              'sources':source_manifest(), 'runtime_contract_sha256':digest((HERE/'runtime-contract.json').read_bytes()),
              'duration_seconds':14400, 'start_wait_seconds':900,
              'predecessor':predecessor}
    save(directory, 'intent.json', intent)
    print(json.dumps({'status':'ready_while_paused','source':identity['source'],'run':identity['run']}), flush=True)


def observe(directory, identity, token, github, *, clock=time.monotonic, wall_clock=time.time, sleep=time.sleep,
            read=read_state, qualify=protocol.observe):
    intent = json.loads((directory/'intent.json').read_text())
    need(all(intent[key] == identity[key] for key in ('source','run','attempt','target')), 'intent_identity')
    need(intent['sources'] == source_manifest() and intent['runtime_contract_sha256'] == digest((HERE/'runtime-contract.json').read_bytes()), 'intent_sources')
    need(0 <= (datetime.datetime.now(datetime.timezone.utc)-p.timestamp(intent['created_at'])).total_seconds() < 180, 'stale_readiness')
    guard = protocol.Continuity(clock=clock, wall_clock=wall_clock)
    wait_start, wait_wall = clock(), wall_clock()
    baseline = intent['baseline']
    result = {'schema':1, **identity, 'started_at':now(), 'passed':False,
              'phase':'waiting_for_separately_authorized_restart', 'cycles':0,
              'read_only':True, 'restart_sent':False, 'canonical_settlement_verified':False}
    trace = []
    try:
        verify_source(identity, github)
        while True:
            need(clock()-wait_start < 900 and wall_clock()-wait_wall < 900, 'restart_wait_expired')
            state = read(token, guard, trace)
            if state['worker']['enabled'] is True:
                validate_state(state, True, baseline, heartbeat=False)
                guard.check(accept=True)
                break
            validate_state(state, False, baseline)
            need(projection(state)['slot_sha256'] == baseline['slot_sha256'], 'paused_slot_changed')
            guard.check(accept=True)
            sleep(3)
        result['phase'] = 'qualifying_first_fresh_settlement'
        bootstrap=qualify(token,state['worker']['last_success_at'],state,
            validate_state=lambda value:validate_state(value,True,baseline,heartbeat=False), project_state=projection,
            trace=trace,clock=clock,wall_clock=wall_clock,sleep=sleep,continuity=guard)
        need(bootstrap.get('canonical_settlement') is True,'bootstrap_settlement_unverified')
        guard.check()
        save(directory,'bootstrap.json',bootstrap)
        state=read(token,guard,trace);validate_state(state,True,baseline)
        result['phase'] = 'observing'
        started, wall_started = clock(), wall_clock()
        while clock()-started < 14400:
            guard.check()
            state = read(token, guard, trace)
            validate_state(state, True, baseline)
            qualified = qualify(token, state['worker']['last_success_at'], state,
                validate_state=lambda value:validate_state(value,True,baseline), project_state=projection,
                trace=trace, clock=clock, wall_clock=wall_clock, sleep=sleep, continuity=guard)
            guard.check()
            need(qualified.get('canonical_settlement') is True, 'settlement_unverified')
            result['cycles'] += 1
            save(directory, 'cycle-'+str(result['cycles'])+'.json', qualified)
            print(json.dumps({'phase':'observing','cycle':result['cycles'],'receipt_sha256':qualified['receipt']['body_sha256']}),flush=True)
        guard.check()
        need(wall_clock()-wall_started >= 14400 and abs((wall_clock()-wall_started)-(clock()-started)) <= 2, 'monitor_clock_divergence')
        need(result['cycles'] >= 2, 'insufficient_recurring_settlements')
        verify_source(identity, github)
        verify_runtime(token, github)
        # Verification above may take time, but cannot erase a late observation.
        guard.check()
        result.update(passed=True,phase='completed',canonical_settlement_verified=True,observation_seconds=clock()-started)
    except BaseException as error:
        result.update(failure=code(error),phase='failed',last_clock_check=guard.last_check)
    finally:
        result['finished_at'] = now()
        save(directory,'observations.json',{'attempts':trace})
        save(directory,'result.json',result)
    return result


def interrupted(signum, frame):
    raise RuntimeError('observer_interrupted')


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('action',choices=('prepare','observe'))
    parser.add_argument('--evidence-dir',required=True,type=Path)
    args = parser.parse_args()
    signal.signal(signal.SIGTERM,interrupted)
    signal.signal(signal.SIGINT,interrupted)
    try:
        identity=environment(os.environ)
        token, github=os.environ['SUPABASE_ACCESS_TOKEN'],os.environ['GITHUB_TOKEN']
        if args.action=='prepare':
            prepare(args.evidence_dir,identity,token,github)
            return 0
        need(identity['mode']=='observe','readiness_cannot_observe_restart')
        result=observe(args.evidence_dir,identity,token,github)
        print(json.dumps(result))
        return 0 if result['passed'] else 1
    except BaseException as error:
        print(json.dumps({'passed':False,'failure':code(error),'read_only':True}))
        return 1


if __name__=='__main__':
    raise SystemExit(main())
