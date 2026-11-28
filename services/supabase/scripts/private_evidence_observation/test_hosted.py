import copy
import datetime
import json
from pathlib import Path
import tempfile
import unittest
from unittest.mock import Mock, patch
import hosted as h


class HostedTests(unittest.TestCase):
    def setUp(self):
        self.env={'GITHUB_REPOSITORY':h.REPOSITORY,'GITHUB_REF':'refs/heads/main',
                  'GITHUB_EVENT_NAME':'workflow_dispatch','GITHUB_RUN_ATTEMPT':'1',
                  'RUNNER_ENVIRONMENT':'github-hosted','GITHUB_SHA':'a'*40,
                  'GITHUB_RUN_ID':'123','SUPABASE_ACCESS_TOKEN':'synthetic','GITHUB_TOKEN':'synthetic'}
        self.identity=h.environment(self.env)

    def test_main_host_first_attempt(self):self.assertEqual(self.identity['run'],123)
    def test_non_main_untrusted_and_retries_rejected(self):
        for key,value in [('GITHUB_REPOSITORY','other/repo'),('GITHUB_REF','refs/heads/other'),('GITHUB_EVENT_NAME','pull_request'),('GITHUB_RUN_ATTEMPT','2'),('RUNNER_ENVIRONMENT','self-hosted'),('GITHUB_SHA','bad')]:
            with self.subTest(key=key),self.assertRaises(h.p.Invalid):h.environment(dict(self.env,**{key:value}))
    def test_missing_credential_does_not_fall_back_to_mac(self):
        with self.assertRaises(h.p.Invalid):h.environment(dict(self.env,SUPABASE_ACCESS_TOKEN=''))
    def test_second_dispatch_cannot_reuse_source(self):
        row={'id':122,'head_sha':self.identity['source'],'path':h.WORKFLOW,'event':'workflow_dispatch'}
        with self.assertRaisesRegex(h.p.Invalid,'later_dispatch'):h.first_dispatch(self.identity,{'total_count':2,'workflow_runs':[row,dict(row,id=123)]})
    def test_first_dispatch_allowed_even_with_later_queued_run(self):
        row={'id':123,'head_sha':self.identity['source'],'path':h.WORKFLOW,'event':'workflow_dispatch'}
        h.first_dispatch(self.identity,{'total_count':2,'workflow_runs':[row,dict(row,id=124)]})
    def test_partial_dispatch_inventory_refuses(self):
        with self.assertRaises(h.p.Invalid):h.first_dispatch(self.identity,{'total_count':101,'workflow_runs':[]})
    def test_projection_never_retains_raw_slot_or_body(self):
        state={'worker':{'enabled':False,'pending_request_id':123,'pending_dispatch_id':'00000000-0000-4000-8000-000000000001','last_result':'success','content':'synthetic private'},'observed_at':'2026-11-28T00:00:00Z','admission':False,'cron_active':False,**{k:'a' for k in ('ledger_md5','objects_md5','stage_md5','other_rollout_md5','cron_identity_md5')}}
        result=h.projection(state)
        self.assertNotIn('pending_request_id',result);self.assertNotIn('content',result)
        self.assertNotIn(state['worker']['pending_dispatch_id'],json.dumps(result))
    def test_unknown_failure_message_redacted(self):self.assertEqual(h.code(ValueError('synthetic secret')),'ValueError')
    def test_known_failure_code_retained(self):self.assertEqual(h.code(h.p.Invalid('control_state')),'control_state')
    def test_unrecognized_lowercase_error_redacted(self):self.assertEqual(h.code(h.p.Invalid('synthetic_secret')),'Invalid')
    def test_arbitrary_network_origin_rejected(self):
        with self.assertRaises(h.p.Invalid):h.json_request('https://example.invalid','synthetic')
    def test_inventory_query_is_pinned_and_readonly(self):
        query=h.protocol.reads.inventory_sql()
        h.protocol.reads.approved_query(query,'inventory')
        with self.assertRaises(Exception):h.protocol.reads.approved_query(query+' DELETE FROM x','inventory')

    def run_observation(self, *, gap=False, paused=False):
        times=[0.,1800000000.]
        state={'worker':{'enabled':not paused,'last_success_at':'2026-11-28T00:00:00Z'}}
        def qualification(token,prior,state,**kwargs):
            times[0]+=60;times[1]+=966 if gap else 60
            kwargs['continuity'].check(accept=True)
            return {'canonical_settlement':True,'receipt':{'body_sha256':'c'*64}}
        def sleeping(seconds):times[0]+=seconds;times[1]+=seconds
        with tempfile.TemporaryDirectory() as directory,patch.object(h,'source_manifest',return_value={'synthetic':'b'*64}),patch.object(h,'verify_source'),patch.object(h,'verify_runtime'),patch.object(h,'validate_state'),patch.object(h,'projection',return_value={'slot_sha256':'s'}),patch('builtins.print'):
            d=Path(directory)
            intent={'schema':1,**self.identity,'created_at':h.now(),'sources':{'synthetic':'b'*64},'runtime_contract_sha256':h.digest((h.HERE/'runtime-contract.json').read_bytes()),'baseline':{'slot_sha256':'s'}}
            (d/'intent.json').write_text(json.dumps(intent))
            result=h.observe(d,self.identity,'synthetic','synthetic',clock=lambda:times[0],wall_clock=lambda:times[1],sleep=sleeping,read=lambda *a:state,qualify=qualification)
            self.assertTrue((d/'result.json').exists())
            return result
    def test_full_four_hour_mocked_clock_requires_canonical_cycles(self):
        result=self.run_observation();self.assertTrue(result['passed']);self.assertEqual(result['cycles'],240)
        self.assertEqual(result['observation_seconds'],14400);self.assertFalse(result['restart_sent'])
    def test_host_loss_is_failed_not_passed_or_auto_resumed(self):
        result=self.run_observation(gap=True);self.assertFalse(result['passed']);self.assertEqual(result['cycles'],0)
    def test_waiting_paused_never_counts_as_restart_qualification(self):
        result=self.run_observation(paused=True);self.assertFalse(result['passed']);self.assertEqual(result['cycles'],0)
        self.assertFalse(result['canonical_settlement_verified'])
    def test_primary_contains_no_protective_mutation_path(self):
        source=(h.HERE/'hosted.py').read_text()
        self.assertNotIn('protect.sql',source);self.assertNotIn('send_query',source)
        self.assertNotIn('reconcile_restart.sql',source)


class BootstrapTests(unittest.TestCase):
 def state(self, enabled, success, pending=False):
  now='2026-11-28T20:00:00+00:00'
  queue={k:0 for k in ('pending','claimable','deferred','live_claims','expired_claims','unknown_age','oldest_pending_age_seconds','oldest_due_age_seconds')}
  health={'schema_version':2,'generated_at':now,'queue':queue,'capture_stage':dict(queue,marker_failures=0),
   'retirement':{k:0 for k in ('photo','audio','video','composition','orphan','objects','oldest_age_seconds','expired_bound_objects','expired_unretirable_objects')},
   'worker':{'enabled':enabled,'cron_active':enabled,'admission_enabled':enabled,'credentials_ready':True,'request_pending':pending,'request_age_seconds':0,'last_result':'success','consecutive_failures':0,'last_receipt_schema_version':4,'success_age_seconds':0,'marker_success_age_seconds':0}}
  worker={'approved_project':h.TARGET,'enabled':enabled,'pending_request_id':123 if pending else None,'pending_dispatch_id':'00000000-0000-4000-8000-000000000001' if pending else None,'last_result':'success','last_http_status':200,'consecutive_failures':0,'last_receipt_schema_version':4,'last_success_at':success,'last_completed_at':success,**{'last_'+k:0 for k in h.p.LIMITS}}
  return {'observed_at':now,'worker':worker,'admission':enabled,'cron_active':enabled,'cron_count':1,'health':health,'routines':{},**{k:'synthetic' for k in ('ledger_md5','objects_md5','stage_md5','other_rollout_md5','cron_identity_md5')}}
 def test_stale_success_allowed_only_for_bounded_bootstrap(self):
  stale='2026-11-28T15:13:00+00:00'
  with patch.dict(h.CONTRACT,{'catalog':{}}):
   h.validate_state(self.state(False,stale),False)
   h.validate_state(self.state(True,stale),True,heartbeat=False)
   with self.assertRaisesRegex(h.p.Invalid,'heartbeat_stale'):h.validate_state(self.state(True,stale),True)
   h.validate_state(self.state(True,'2026-11-28T19:59:59+00:00'),True)
 def test_real_bootstrap_parser_accepts_first_fresh_settlement(self):
  stale='2026-11-28T15:13:00+00:00';fresh='2026-11-28T19:59:59+00:00';times=[0.]
  enabled=self.state(True,stale,True);settled=self.state(True,fresh)
  response={'observed_at':enabled['observed_at'],'responses':[{'status_code':200,'timed_out':False,'error_msg':None,'created':fresh,'content':json.dumps({'schema_version':4,'dispatch_id':enabled['worker']['pending_dispatch_id'],**{k:0 for k in h.p.LIMITS}})}]}
  values=iter([enabled,response,settled])
  with patch.dict(h.CONTRACT,{'catalog':{}}):
   result=h.protocol.observe('synthetic',stale,enabled,validate_state=lambda state:h.validate_state(state,True,heartbeat=False),project_state=h.projection,trace=[],clock=lambda:times[0],wall_clock=lambda:times[0],sleep=lambda seconds:times.__setitem__(0,times[0]+seconds),read=lambda *args,**kw:[next(values)])
   self.assertTrue(result['canonical_settlement'])
   h.validate_state(settled,True)
 def test_enabled_without_fresh_response_expires_at_existing_budget(self):
  stale='2026-11-28T15:13:00+00:00';times=[0.];state=self.state(True,stale,True)
  def read(token,sql,label,**kwargs):return [state if label=='state' else {'observed_at':state['observed_at'],'responses':[]}]
  with patch.dict(h.CONTRACT,{'catalog':{}}),self.assertRaises(h.protocol.receipt.Invalid):
   h.protocol.observe('synthetic',stale,state,validate_state=lambda value:h.validate_state(value,True,heartbeat=False),project_state=h.projection,trace=[],clock=lambda:times[0],wall_clock=lambda:times[0],sleep=lambda seconds:times.__setitem__(0,times[0]+seconds),read=read)
  self.assertGreaterEqual(times[0],300)

 def test_held_pair_requires_recovery_before_observation_dispatch(self):
  state=self.state(False,'2026-11-28T15:13:00+00:00',True)
  h.require_start_slot(state,{'mode':'readiness'})
  with self.assertRaisesRegex(h.p.Invalid,'held_slot_requires_separate_recovery'):
   h.require_start_slot(state,{'mode':'observe'})
  h.require_start_slot(self.state(False,'2026-11-28T15:13:00+00:00'),{'mode':'observe'})

if __name__=='__main__':unittest.main()
