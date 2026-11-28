import copy
import importlib.util
import json
from pathlib import Path
import unittest
import tempfile
from unittest.mock import Mock

spec = importlib.util.spec_from_file_location('protocol', Path(__file__).with_name('observation_protocol.py'))
p = importlib.util.module_from_spec(spec); spec.loader.exec_module(p)
D = '00000000-0000-4000-8000-000000000001'
T = '2026-11-28T12:00:00+00:00'
N = '2026-11-28T12:00:01+00:00'
OLD = '2026-11-28T11:59:00+00:00'


class Clock:
    def __init__(self): self.t = 0
    def now(self): return self.t
    def sleep(self, seconds): self.t += seconds


class ProtocolTests(unittest.TestCase):
    def setUp(self):
        self.clock = Clock(); self.trace = []; self.deadlines = []
        self.marker_record={'target':'qlarqavoqhkuwzmevrmf','candidate':'a'*40,'action':'protect',
            'approval_sha256':'b'*64,'query_sha256':'c'*64,'sources_sha256':'d'*64,'recorded_at':T}
        self.pending = {'worker': {'pending_request_id': 123, 'pending_dispatch_id': D}}
        self.settled = {'worker': {'pending_request_id': None, 'pending_dispatch_id': None,
            'last_result': 'success', 'last_http_status': 200, 'consecutive_failures': 0,
            'last_receipt_schema_version': 4, 'last_success_at': T, 'last_completed_at': T,
            **{'last_'+k:0 for k in p.receipt.LIMITS}}}
        self.response = {'observed_at': N, 'responses': [{'status_code':200, 'timed_out':False,
            'error_msg':None, 'created':T, 'content':json.dumps({'schema_version':4,'dispatch_id':D,
            **{k:0 for k in p.receipt.LIMITS}})}]}

    def run_observe(self, values, validator=lambda _:None, prior=OLD):
        values = iter(values)
        def read(token, sql, label, **kwargs):
            self.deadlines.append((label, kwargs['deadline']))
            value = next(values)
            if isinstance(value, Exception): raise value
            if callable(value): return value()
            return [copy.deepcopy(value)]
        return p.observe('synthetic', prior, self.pending, validate_state=validator,
            project_state=lambda _: {'safe':True}, trace=self.trace, clock=self.clock.now,
            wall_clock=self.clock.now, sleep=self.clock.sleep, read=read)

    def test_success_requires_canonical_settlement(self):
        result = self.run_observe([self.pending,self.response,self.settled])
        self.assertTrue(result['canonical_settlement']); self.assertFalse(result['real_object_deletion_qualified'])
        self.assertEqual(self.deadlines[:2], [('state',90),('receipt',90)])
        self.assertEqual(self.clock.t, 3)

    def test_state_and_receipt_share_deadline(self):
        def slow_state(): self.clock.t += 60; return [self.pending]
        def late_receipt(): self.clock.t += 31; return [self.response]
        with self.assertRaises(p.receipt.Invalid): self.run_observe([slow_state,late_receipt])
        self.assertEqual(self.deadlines, [('state',90),('receipt',90)])

    def test_success_at_exact_deadline_is_rejected(self):
        def late(): self.clock.t=90; return [self.response]
        with self.assertRaises(p.receipt.Invalid): self.run_observe([self.settled,late])

    def test_validation_failure_never_reads_receipt(self):
        def reject(_): raise ValueError('accounting_drift')
        with self.assertRaises(ValueError): self.run_observe([self.pending],reject)
        self.assertEqual([x[0] for x in self.deadlines],['state'])

    def test_read_failure_does_not_advance_observation(self):
        with self.assertRaises(TimeoutError): self.run_observe([TimeoutError()])
        self.assertEqual(self.clock.t,0)

    def test_missing_response_has_original_300_second_bound(self):
        missing={'observed_at':N,'responses':[]}
        with self.assertRaises(p.receipt.Invalid): self.run_observe([self.pending,missing]*101)
        self.assertEqual(self.clock.t,300)
        self.assertLessEqual(max(d for _,d in self.deadlines),300)

    def test_transport_and_schema_failures_not_hidden(self):
        for mutate in ('http','timeout','uuid','counter'):
            bad=copy.deepcopy(self.response)
            if mutate=='http': bad['responses'][0]['status_code']=503
            if mutate=='timeout': bad['responses'][0]['timed_out']=True
            if mutate=='uuid': bad['responses'][0]['content']=bad['responses'][0]['content'].replace(D,D[:-1]+'2')
            if mutate=='counter': bad['responses'][0]['content']=bad['responses'][0]['content'].replace('"claimed": 0','"claimed": 1')
            with self.subTest(mutate=mutate),self.assertRaises(p.receipt.Invalid): self.run_observe([self.pending,bad])

    def test_old_receipt_rejected(self):
        with self.assertRaises(p.receipt.Invalid): self.run_observe([self.pending,self.response],prior=T)

    def test_database_mismatch_rejected(self):
        self.settled['worker']['last_success_at']=OLD
        with self.assertRaises(p.receipt.Invalid): self.run_observe([self.pending,self.response,self.settled])

    def test_acknowledged_pause_retained_when_drain_busy(self):
        send=Mock(); read=Mock(return_value=({'paused':True},T)); drain=Mock(side_effect=ValueError('busy'))
        result=p.protective_pause(send_once=send,paused_readback=read,drain=drain)
        self.assertTrue(result['transaction_acknowledged']); self.assertTrue(result['controls_paused'])
        self.assertFalse(result['positive_drain']); self.assertEqual(result['failure_stage'],'drain')
        send.assert_called_once(); drain.assert_called_once_with(T)

    def test_ambiguous_write_never_retried(self):
        send=Mock(side_effect=TimeoutError()); read=Mock(); drain=Mock()
        result=p.protective_pause(send_once=send,paused_readback=read,drain=drain)
        self.assertFalse(result['transaction_acknowledged']); self.assertEqual(result['failure_stage'],'send')
        send.assert_called_once(); read.assert_not_called(); drain.assert_not_called()

    def test_readback_failure_keeps_ack(self):
        result=p.protective_pause(send_once=Mock(),paused_readback=Mock(side_effect=TimeoutError()),drain=Mock())
        self.assertTrue(result['transaction_acknowledged']); self.assertFalse(result['controls_paused'])
        self.assertEqual(result['failure_stage'],'readback')

    def test_complete_pause_does_not_clear_effects(self):
        result=p.protective_pause(send_once=Mock(),paused_readback=lambda:({'paused':True},T),drain=lambda _: {'zero':True})
        self.assertTrue(result['positive_drain']); self.assertFalse(result['slot_or_effects_cleared'])

    def test_ambiguous_transport_leaves_marker_and_prohibits_replay(self):
        with tempfile.TemporaryDirectory() as directory:
            marker=Path(directory)/'protect-may-have-sent.json'
            def transport():
                self.assertEqual(json.loads(marker.read_text()), self.marker_record)
                raise TimeoutError()
            sender=Mock(side_effect=transport)
            callback=lambda:p.send_once(marker,self.marker_record,validate_approval=lambda record:record==self.marker_record,
                send=sender,expected_ack='paused')
            result=p.protective_pause(send_once=callback,paused_readback=Mock(),drain=Mock())
            self.assertEqual(result['failure_stage'],'send'); self.assertTrue(marker.exists())
            with self.assertRaises(FileExistsError): callback()
            sender.assert_called_once()

    def test_unapproved_send_creates_no_marker_and_calls_no_transport(self):
        with tempfile.TemporaryDirectory() as directory:
            marker=Path(directory)/'attempt.json'; sender=Mock()
            with self.assertRaises(ValueError):
                p.send_once(marker,self.marker_record,validate_approval=Mock(side_effect=ValueError()),send=sender,expected_ack='ok')
            self.assertFalse(marker.exists()); sender.assert_not_called()

    def test_acknowledgement_mismatch_retains_reservation(self):
        with tempfile.TemporaryDirectory() as directory:
            marker=Path(directory)/'attempt.json'
            with self.assertRaises(p.receipt.Invalid):
                p.send_once(marker,self.marker_record,validate_approval=lambda record:record==self.marker_record,send=lambda:[],expected_ack='ok')
            self.assertTrue(marker.exists())

    def test_marker_fsync_failure_never_calls_transport(self):
        from unittest.mock import patch
        with tempfile.TemporaryDirectory() as directory,patch.object(p.os,'fsync',side_effect=OSError()):
            marker=Path(directory)/'attempt.json'; sender=Mock()
            with self.assertRaises(OSError):
                p.send_once(marker,self.marker_record,validate_approval=lambda record:record==self.marker_record,send=sender,expected_ack='ok')
            self.assertTrue(marker.exists()); sender.assert_not_called()

    def test_numeric_ack_is_not_boolean_success(self):
        with tempfile.TemporaryDirectory() as directory:
            marker=Path(directory)/'attempt.json'
            with self.assertRaises(p.receipt.Invalid):
                p.send_once(marker,self.marker_record,validate_approval=lambda record:record==self.marker_record,send=lambda:[{'ok':1}],expected_ack='ok')
            self.assertTrue(marker.exists())


    def test_false_approval_return_prevents_marker_and_send(self):
        with tempfile.TemporaryDirectory() as directory:
            marker=Path(directory)/'attempt.json'; sender=Mock()
            with self.assertRaises(p.receipt.Invalid):
                p.send_once(marker,self.marker_record,validate_approval=lambda _:False,send=sender,expected_ack='ok')
            self.assertFalse(marker.exists()); sender.assert_not_called()

    def test_mismatched_query_digest_is_rejected_before_marker(self):
        with tempfile.TemporaryDirectory() as directory:
            marker=Path(directory)/'attempt.json'; sender=Mock(); changed=dict(self.marker_record,query_sha256='e'*64)
            with self.assertRaises(p.receipt.Invalid):
                p.send_once(marker,changed,validate_approval=lambda record:record==self.marker_record,send=sender,expected_ack='ok')
            self.assertFalse(marker.exists()); sender.assert_not_called()

    def test_unsafe_marker_field_rejected_before_validator(self):
        with tempfile.TemporaryDirectory() as directory:
            marker=Path(directory)/'attempt.json'; sender=Mock(); validator=Mock(return_value=True)
            with self.assertRaises(p.receipt.Invalid):
                p.send_once(marker,dict(self.marker_record,body='synthetic'),validate_approval=validator,send=sender,expected_ack='ok')
            self.assertFalse(marker.exists()); sender.assert_not_called(); validator.assert_not_called()



    def test_new_pair_after_reconciliation_is_qualified_against_completed_receipt(self):
        # Commit may be followed immediately by cron. Only its new receipt can
        # qualify restart, never the earlier reconciled request.
        newer='00000000-0000-4000-8000-000000000002'
        self.pending['worker']['pending_request_id']=124
        self.pending['worker']['pending_dispatch_id']=newer
        self.response['responses'][0]['content']=self.response['responses'][0]['content'].replace(D,newer)
        self.response['responses'][0]['created']=N
        self.response['observed_at']='2026-11-28T12:00:02+00:00'
        self.settled['worker']['last_completed_at']=N
        self.settled['worker']['last_success_at']=N
        result=self.run_observe([self.pending,self.response,self.settled],prior=T)
        self.assertTrue(result['canonical_settlement'])
        self.assertEqual(result['receipt']['created'],N)

    def test_strict_parser_rejects_invalid_and_duplicate_json_before_settlement(self):
        for content in ('{invalid',self.response['responses'][0]['content'].replace('"schema_version": 4','"schema_version": 4, "schema_version": 4')):
            with self.subTest(content=content):
                changed=copy.deepcopy(self.response);changed['responses'][0]['content']=content
                with self.assertRaises(p.receipt.Invalid):self.run_observe([self.pending,changed])


if __name__=='__main__': unittest.main()
