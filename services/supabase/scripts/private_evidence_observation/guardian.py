"""Sole once-only protective-pause sender; never restart, reconcile, or clear."""
import argparse
import datetime
import hashlib
import json
import os
from pathlib import Path
import time
import urllib.request
import hosted as h
import approval

PROTECT_SHA256 = 'e0cff96587e2d551763d6da4f348b853c299318b577d3868615a64e7b63c5fdf'
DRAIN_SHA256 = '77785864a7bd9d1935ee34827c1504ee38a1db8780e33b4e0690a627b999889c'


def authority(env):
    identity = h.environment(env)
    h.need(env.get('GITHUB_JOB')=='guardian' and identity['mode']=='observe','guardian_job_required')
    return identity


def reviewed_sql(name, digest):
    raw = (h.HERE/name).read_bytes()
    h.need(h.digest(raw) == digest, 'guardian_sql_changed')
    return raw.decode()


def terminal_success(result, identity, outcome):
    return (outcome == 'success' and isinstance(result,dict) and result.get('passed') is True
            and result.get('phase') == 'completed' and result.get('canonical_settlement_verified') is True
            and all(result.get(k) == identity[k] for k in ('source','run','attempt','target'))
            and type(result.get('cycles')) is int and result['cycles'] >= 2
            and type(result.get('observation_seconds')) in (int,float) and 14400 <= result['observation_seconds'] < 14700)


def verify_intent(directory, identity):
    intent = json.loads((directory/'intent.json').read_text())
    h.need(intent.get('schema') == 1 and intent.get('mode')=='observe' and intent.get('read_only') is True
           and all(intent.get(k) == identity[k] for k in ('source','run','attempt','target'))
           and intent.get('sources') == h.source_manifest(), 'guardian_intent_binding')
    age = (datetime.datetime.now(datetime.timezone.utc)-h.p.timestamp(intent['created_at'])).total_seconds()
    h.need(0 <= age < 6*3600,'guardian_window_expired')
    return intent


def prepare(directory, identity, token, github, outcome):
    intent = verify_intent(directory, identity)
    h.verify_source(identity, github)
    result_path=directory/'result.json'
    result=json.loads(result_path.read_text()) if result_path.exists() else None
    if terminal_success(result,identity,outcome):
        h.save(directory,'guardian-decision.json',{'action':'none','reason':'qualified_observation','identity':identity})
        return False
    h.verify_runtime(token, github)
    guard=h.protocol.Continuity()
    state=h.read_state(token,guard,[])
    h.need(state['worker']['approved_project']==h.TARGET and state['cron_count']==1
           and state['cron_identity_md5']==intent['baseline']['cron_identity_md5'], 'guardian_target_identity')
    already_paused=all(value is False for value in (state['worker']['enabled'],state['admission'],state['cron_active']))
    if already_paused:
        h.save(directory,'guardian-decision.json',{'action':'none','reason':'already_paused_unqualified','identity':identity,
               'projection':h.projection(state),'observation_passed':False})
        return False
    authorized=approval.validate(os.environ.get('EVIDENCE_RECOVERY_APPROVAL'),identity,(directory/'intent.json').read_bytes(),h.source_manifest(),PROTECT_SHA256)
    sql=reviewed_sql('protect.sql',PROTECT_SHA256)
    jobs=h.json_request(h.GITHUB+'/actions/runs/'+str(identity['run'])+'/jobs?per_page=100',github)['jobs']
    owned=[job for job in jobs if job['name']=='guardian' and job['status']=='in_progress' and job['run_id']==identity['run']]
    h.need(len(owned)==1,'guardian_job_identity')
    marker={'schema':1,**identity,'operation':'protective-pause-only','created_at':h.now(),
            'approval_sha256':authorized['sha256'],'guardian_job_id':owned[0]['id'],'sql_sha256':h.digest(sql.encode()),'sources':h.source_manifest(),
            'intent_sha256':h.digest((directory/'intent.json').read_bytes()),'automatic_retry':False}
    # This reservation MUST be uploaded successfully before the workflow's send
    # step. No resumed/retried workflow attempt is accepted by authority().
    h.save(directory,'guard-send-reservation.json',marker)
    h.save(directory,'guardian-decision.json',{'action':'send','identity':identity,'observation_passed':False})
    return True


def send_query(token,sql):
    request=urllib.request.Request(h.API+'/database/query',data=json.dumps({'read_only':False,'query':sql}).encode(),
        headers={'Authorization':'Bearer '+token,'Content-Type':'application/json'},method='POST')
    with h.protocol.hard_window(45):
        with urllib.request.build_opener(h.protocol.reads.NoRedirect(),urllib.request.ProxyHandler({})).open(request,timeout=20) as response:
            raw=response.read(1048577)
    h.need(len(raw)<=1048576,'guardian_response_limit')
    return json.loads(raw)


def validate_marker(marker, identity, directory):
    h.need(marker.get('schema')==1 and marker.get('operation')=='protective-pause-only'
           and all(marker.get(k)==identity[k] for k in ('source','run','attempt','target'))
           and type(marker.get('guardian_job_id')) is int and marker['guardian_job_id']>0
           and marker.get('sql_sha256')==PROTECT_SHA256 and marker.get('automatic_retry') is False
           and marker.get('sources')==h.source_manifest()
           and marker.get('intent_sha256')==h.digest((directory/'intent.json').read_bytes()),'guardian_marker_binding')
    age=(datetime.datetime.now(datetime.timezone.utc)-h.p.timestamp(marker['created_at'])).total_seconds()
    h.need(0<=age<300,'guardian_marker_expired')


def send(directory, identity, token, github, *, sender=send_query):
    verify_intent(directory,identity)
    authorized=approval.validate(os.environ.get('EVIDENCE_RECOVERY_APPROVAL'),identity,(directory/'intent.json').read_bytes(),h.source_manifest(),PROTECT_SHA256)
    marker=json.loads((directory/'guard-send-reservation.json').read_text())
    h.need(marker.get('approval_sha256')==authorized['sha256'],'guardian_approval_changed')
    validate_marker(marker,identity,directory)
    # Durable upload acknowledgement is bound to this exact run/artifact by the
    # workflow; guard-send-reservation remains the may-have-sent authority.
    h.need(os.environ.get('GUARD_RESERVATION_UPLOADED')=='true','reservation_not_uploaded')
    guard=h.protocol.Continuity()
    h.verify_source(identity,github)
    h.verify_runtime(token,github)
    jobs=h.json_request(h.GITHUB+'/actions/runs/'+str(identity['run'])+'/jobs?per_page=100',github)['jobs']
    h.need(any(job['id']==marker['guardian_job_id'] and job['name']=='guardian' and job['status']=='in_progress' and job['run_id']==identity['run'] for job in jobs),'guardian_job_changed')
    guard.check()
    sql=reviewed_sql('protect.sql',PROTECT_SHA256)
    report={'schema':1,**identity,'passed':False,'observation_passed':False,'send_attempted':False,
            'transaction_acknowledged':False,'controls_paused':False,'positive_drain':False}
    # Local exclusive marker prevents a second invocation within this job.
    h.save(directory,'guard-local-send.json',{'reservation_sha256':h.digest((directory/'guard-send-reservation.json').read_bytes()),'at':h.now()})
    try:
        report['send_attempted']=True
        rows=sender(token,sql)
        h.need(rows==[{'protective_pause_acknowledged':True}] and rows[0]['protective_pause_acknowledged'] is True,'pause_acknowledgement_ambiguous')
        report['transaction_acknowledged']=True
        state=h.read_state(token,h.protocol.Continuity(),[])
        h.need(state['worker']['approved_project']==h.TARGET and all(value is False for value in (state['worker']['enabled'],state['admission'],state['cron_active'])),'pause_readback')
        report.update(controls_paused=True,projection=h.projection(state))
        cutoff=state['observed_at'];h.p.timestamp(cutoff)
        sql=reviewed_sql('drain.sql',DRAIN_SHA256).replace('__CUTOFF__',cutoff)
        drain=sender(token,sql)
        h.need(len(drain)==1 and all(drain[0].get(k) is True for k in ('read_only','full_stats','tracking'))
               and all(type(drain[0].get(k)) is int and drain[0][k]==0 for k in ('pre_cutoff_transactions','prepared_transactions','unknown_database_activity','unknown_cluster_activity'))
               and h.p.timestamp(drain[0]['observed_at'])>=h.p.timestamp(cutoff),'positive_drain_unverified')
        report.update(positive_drain=True,passed=True)
    except BaseException as error:
        report['failure_type']=type(error).__name__
    h.save(directory,'guardian-result.json',report)
    return report


def main():
    parser=argparse.ArgumentParser(description=__doc__)
    parser.add_argument('action',choices=('prepare','send'))
    parser.add_argument('--evidence-dir',required=True,type=Path)
    args=parser.parse_args()
    try:
        identity=authority(os.environ)
        token,github=os.environ['SUPABASE_ACCESS_TOKEN'],os.environ['GITHUB_TOKEN']
        if args.action=='prepare':
            needed=prepare(args.evidence_dir,identity,token,github,os.environ.get('OBSERVER_RESULT'))
            with open(os.environ['GITHUB_OUTPUT'],'a') as output:output.write('send_pause='+str(needed).lower()+'\n')
            print(json.dumps({'prepared':True,'pause_needed':needed,'restart_sent':False}))
            return 0
        result=send(args.evidence_dir,identity,token,github)
        print(json.dumps(result))
        return 0 if result['passed'] else 1
    except BaseException as error:
        print(json.dumps({'passed':False,'failure_type':type(error).__name__,'manual_recovery_required':True}))
        return 1


if __name__=='__main__':raise SystemExit(main())
