import json
import unittest
from pathlib import Path
from unittest.mock import patch
import approval as a
import hosted as h
import guardian as g

class ApprovalTests(unittest.TestCase):
 def setUp(self):
  self.identity={'source':'a'*40,'run':123,'attempt':1,'target':h.TARGET}
  self.intent=b'{"synthetic":true}'
  self.sources=h.source_manifest()
  self.record={'schema':1,'approved':True,'operation':'protective-pause-only',**self.identity,
   'guardian_job':'guardian','sql_sha256':g.PROTECT_SHA256,'intent_sha256':h.digest(self.intent),
   'sources_sha256':h.digest(json.dumps(self.sources,sort_keys=True).encode()),
   'proposal_sha256':'b'*64,'tests_sha256':'c'*64,'review_sha256':'d'*64,
   'tests_finished_at':'2026-01-01T00:00:00Z','reviewed_at':'2026-01-02T00:00:00Z','approved_at':'2026-01-03T00:00:00Z',
   'user_approval_sha256':'e'*64,'origin':'direct-user-message','local_protection_delegated':True,'exclusive_maintenance_window':True}
 def verify(self,record=None):return a.validate(json.dumps(record or self.record),self.identity,self.intent,self.sources,g.PROTECT_SHA256)
 def test_exact_record_accepted(self):self.assertEqual(self.verify()['record'],self.record)
 def test_literal_input_is_not_approval(self):
  with self.assertRaises(Exception):a.validate('OBSERVE_AND_PROTECT_qlarqavoqhkuwzmevrmf',self.identity,self.intent,self.sources,g.PROTECT_SHA256)
 def test_wrong_run_source_target_guardian_and_operation_rejected(self):
  for key,value in [('run',124),('source','b'*40),('target','other'),('guardian_job','observe'),('operation','restart'),('attempt',2),('approved',1)]:
   with self.subTest(key=key),self.assertRaises(h.p.Invalid):self.verify(dict(self.record,**{key:value}))
 def test_wrong_sql_intent_sources_and_order_rejected(self):
  for key,value in [('sql_sha256','0'*64),('intent_sha256','0'*64),('sources_sha256','0'*64),('approved_at','2025-12-01T00:00:00Z'),('local_protection_delegated',False),('exclusive_maintenance_window',False)]:
   with self.subTest(key=key),self.assertRaises(h.p.Invalid):self.verify(dict(self.record,**{key:value}))
 def test_workflow_bytes_are_bound(self):
  self.assertIn(h.WORKFLOW,self.sources);self.assertIn(h.READINESS_WORKFLOW,self.sources)
  changed=dict(self.sources);changed[h.WORKFLOW]='0'*64
  with self.assertRaises(h.p.Invalid):a.validate(json.dumps(self.record),self.identity,self.intent,changed,g.PROTECT_SHA256)
 def test_duplicate_fields_refused(self):
  raw=json.dumps(self.record).replace('"approved": true','"approved": true, "approved": true')
  with self.assertRaises(h.p.Invalid):a.validate(raw,self.identity,self.intent,self.sources,g.PROTECT_SHA256)
 def test_unknown_fields_refused(self):
  with self.assertRaises(h.p.Invalid):self.verify(dict(self.record,arbitrary_action='send'))

if __name__=='__main__':unittest.main()
