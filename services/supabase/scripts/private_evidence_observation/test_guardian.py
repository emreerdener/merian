import json
import os
from pathlib import Path
import tempfile
import unittest
from unittest.mock import Mock,patch
import guardian as g
import hosted as h


class GuardianTests(unittest.TestCase):
    def setUp(self):
        self.env={'GITHUB_REPOSITORY':h.REPOSITORY,'GITHUB_REF':'refs/heads/main','GITHUB_EVENT_NAME':'workflow_dispatch','GITHUB_RUN_ATTEMPT':'1','RUNNER_ENVIRONMENT':'github-hosted','GITHUB_SHA':'a'*40,'GITHUB_RUN_ID':'123','SUPABASE_ACCESS_TOKEN':'synthetic','GITHUB_TOKEN':'synthetic','GITHUB_JOB':'guardian','EVIDENCE_RECOVERY_APPROVAL':'synthetic-record'}
        self.identity=g.authority(self.env)
    def test_pause_reservation_requires_authorization(self):
        state={'worker':{'approved_project':h.TARGET,'enabled':True},'admission':True,'cron_active':True,'cron_count':1,'cron_identity_md5':'synthetic'}
        with tempfile.TemporaryDirectory() as directory,patch.object(g,'verify_intent',return_value={'baseline':{'cron_identity_md5':'synthetic'}}),patch.object(h,'verify_source'),patch.object(h,'verify_runtime'),patch.object(h,'read_state',return_value=state),patch.dict(os.environ,{'EVIDENCE_RECOVERY_APPROVAL':''}):
            d=Path(directory);(d/'intent.json').write_text('{}')
            with self.assertRaises(h.p.Invalid):g.prepare(d,self.identity,'synthetic','synthetic','failure')
            self.assertFalse((d/'guard-send-reservation.json').exists())
    def test_successful_readonly_decision_requires_no_mutation_approval(self):
        result={**self.identity,'passed':True,'phase':'completed','canonical_settlement_verified':True,'cycles':240,'observation_seconds':14400}
        with tempfile.TemporaryDirectory() as directory,patch.object(g,'verify_intent'),patch.object(h,'verify_source'),patch.object(g.approval,'validate',side_effect=AssertionError('no mutation authority needed')),patch.dict(os.environ,{'EVIDENCE_RECOVERY_APPROVAL':''}):
            d=Path(directory);(d/'result.json').write_text(json.dumps(result))
            self.assertFalse(g.prepare(d,self.identity,'synthetic','synthetic','success'))
            self.assertEqual(json.loads((d/'guardian-decision.json').read_text())['reason'],'qualified_observation')
            self.assertFalse((d/'guard-send-reservation.json').exists())
    def test_primary_cannot_be_guardian(self):
        with self.assertRaises(h.p.Invalid):g.authority(dict(self.env,GITHUB_JOB='observe'))
    def test_rerun_cannot_resend(self):
        with self.assertRaises(h.p.Invalid):g.authority(dict(self.env,GITHUB_RUN_ATTEMPT='2'))
    def test_success_requires_complete_qualified_identity(self):
        result={**self.identity,'passed':True,'phase':'completed','canonical_settlement_verified':True,'cycles':240,'observation_seconds':14400}
        self.assertTrue(g.terminal_success(result,self.identity,'success'))
        for field,value in [('run',124),('source','b'*40),('passed',1),('canonical_settlement_verified',False),('observation_seconds',100),('cycles',0)]:
            with self.subTest(field=field):self.assertFalse(g.terminal_success(dict(result,**{field:value}),self.identity,'success'))
        self.assertFalse(g.terminal_success(result,self.identity,'cancelled'))
    def setup_send(self,directory):
        d=Path(directory);(d/'intent.json').write_text('{}')
        marker={'schema':1,**self.identity,'operation':'protective-pause-only','created_at':h.now(),'approval_sha256':'e'*64,'guardian_job_id':456,'sql_sha256':g.PROTECT_SHA256,'automatic_retry':False,'sources':h.source_manifest(),'intent_sha256':h.digest((d/'intent.json').read_bytes())}
        (d/'guard-send-reservation.json').write_text(json.dumps(marker));return d,marker
    def send_patches(self):
        return [patch.object(g,'verify_intent'),patch.object(g.approval,'validate',return_value={'sha256':'e'*64}),patch.object(h,'verify_source'),patch.object(h,'verify_runtime'),patch.object(h,'json_request',return_value={'jobs':[{'id':456,'name':'guardian','status':'in_progress','run_id':123}]}),patch.dict(os.environ,{'GUARD_RESERVATION_UPLOADED':'true'})]
    def test_upload_failure_prevents_any_send(self):
        with tempfile.TemporaryDirectory() as directory,patch.object(g,'verify_intent'),patch.object(g.approval,'validate',return_value={'sha256':'e'*64}),patch.dict(os.environ,{'GUARD_RESERVATION_UPLOADED':'false'}):
            d,_=self.setup_send(directory);sender=Mock()
            with self.assertRaises(h.p.Invalid):g.send(d,self.identity,'synthetic','synthetic',sender=sender)
            sender.assert_not_called();self.assertFalse((d/'guard-local-send.json').exists())
    def test_ambiguous_send_is_never_retried(self):
        patches=self.send_patches()
        for item in patches:item.start();self.addCleanup(item.stop)
        with tempfile.TemporaryDirectory() as directory:
            d,_=self.setup_send(directory);sender=Mock(side_effect=TimeoutError())
            result=g.send(d,self.identity,'synthetic','synthetic',sender=sender)
            self.assertTrue(result['send_attempted']);self.assertFalse(result['passed']);self.assertTrue((d/'guard-local-send.json').exists())
            with self.assertRaises(FileExistsError):g.send(d,self.identity,'synthetic','synthetic',sender=sender)
            sender.assert_called_once()
    def test_wrong_run_source_action_query_and_job_rejected(self):
        with tempfile.TemporaryDirectory() as directory:
            d,marker=self.setup_send(directory)
            for field,value in [('run',124),('source','b'*40),('operation','restart'),('sql_sha256','0'*64),('guardian_job_id',None),('automatic_retry',True)]:
                with self.subTest(field=field),self.assertRaises(h.p.Invalid):g.validate_marker(dict(marker,**{field:value}),self.identity,d)
    def test_stale_reservation_requires_manual_recovery(self):
        with tempfile.TemporaryDirectory() as directory:
            d,marker=self.setup_send(directory);marker['created_at']='2020-01-01T00:00:00Z'
            with self.assertRaises(h.p.Invalid):g.validate_marker(marker,self.identity,d)
    def test_interruption_after_upload_is_not_proof_of_send(self):
        with tempfile.TemporaryDirectory() as directory:
            d,marker=self.setup_send(directory)
            self.assertFalse((d/'guard-local-send.json').exists())
            self.assertFalse((d/'guardian-result.json').exists())
            self.assertNotIn('transaction_acknowledged',marker)
    def test_protect_sql_is_original_and_preserves_pair(self):
        sql=g.reviewed_sql('protect.sql',g.PROTECT_SHA256)
        self.assertNotIn('pending_request_id=',sql);self.assertNotIn('DELETE ',sql)
        self.assertNotIn('enabled=true',sql);self.assertIn("jsonb_set(w,'{enabled}','false'::jsonb)",sql)

    def test_acknowledged_pause_requires_readback_and_positive_drain(self):
        patches=self.send_patches()
        for item in patches:item.start();self.addCleanup(item.stop)
        state={'observed_at':'2026-11-28T20:00:00+00:00','worker':{'approved_project':h.TARGET,'enabled':False},'admission':False,'cron_active':False}
        drain={'observed_at':state['observed_at'],**{k:True for k in ('read_only','full_stats','tracking')},**{k:0 for k in ('pre_cutoff_transactions','prepared_transactions','unknown_database_activity','unknown_cluster_activity')}}
        with tempfile.TemporaryDirectory() as directory,patch.object(h,'read_state',return_value=state),patch.object(h,'projection',return_value={'enabled':False}):
            d,_=self.setup_send(directory)
            sender=Mock(side_effect=[[{'protective_pause_acknowledged':True}],[drain]])
            result=g.send(d,self.identity,'synthetic','synthetic',sender=sender)
            self.assertTrue(result['passed']);self.assertTrue(result['positive_drain'])
            self.assertFalse(result['observation_passed']);self.assertEqual(sender.call_count,2)
            self.assertEqual(sender.call_args_list[0].args[1],g.reviewed_sql('protect.sql',g.PROTECT_SHA256))
            self.assertIn('BEGIN TRANSACTION READ ONLY',sender.call_args_list[1].args[1])
    def test_pause_ack_without_paused_readback_remains_unverified(self):
        patches=self.send_patches()
        for item in patches:item.start();self.addCleanup(item.stop)
        state={'worker':{'approved_project':h.TARGET,'enabled':True},'admission':True,'cron_active':True}
        with tempfile.TemporaryDirectory() as directory,patch.object(h,'read_state',return_value=state):
            d,_=self.setup_send(directory);sender=Mock(return_value=[{'protective_pause_acknowledged':True}])
            result=g.send(d,self.identity,'synthetic','synthetic',sender=sender)
            self.assertFalse(result['passed']);self.assertTrue(result['transaction_acknowledged'])
            self.assertFalse(result['controls_paused']);sender.assert_called_once()
    def test_nonboolean_ack_does_not_claim_pause(self):
        patches=self.send_patches()
        for item in patches:item.start();self.addCleanup(item.stop)
        with tempfile.TemporaryDirectory() as directory:
            d,_=self.setup_send(directory);sender=Mock(return_value=[{'protective_pause_acknowledged':1}])
            result=g.send(d,self.identity,'synthetic','synthetic',sender=sender)
            self.assertFalse(result['passed']);self.assertFalse(result['transaction_acknowledged']);sender.assert_called_once()

if __name__=='__main__':unittest.main()
