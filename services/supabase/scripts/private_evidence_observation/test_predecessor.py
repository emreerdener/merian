import copy
import json
import unittest
from unittest.mock import Mock, patch
import hosted as h


class PredecessorTests(unittest.TestCase):
    def setUp(self):
        self.record=json.loads((h.HERE/'recovery-predecessor.json').read_text())
        self.identity={'source':'a'*40,'run':self.record['run']+1,'attempt':1,'target':h.TARGET,'mode':'observe'}
        self.run={'head_sha':self.record['source'],'head_branch':'main','path':h.WORKFLOW,
                  'event':'workflow_dispatch','run_attempt':1,'status':'completed','conclusion':'failure'}
        self.jobs={'total_count':2,'jobs':[{'name':n,'conclusion':c,'status':'completed','run_id':self.record['run']}
                   for n,c in [('observe','failure'),('guardian','success')]]}
        self.artifacts={'total_count':3,'artifacts':[dict(a,expired=False,workflow_run={
            'id':self.record['run'],'head_sha':self.record['source'],'head_branch':'main',
            'repository_id':1174814681,'head_repository_id':1174814681}) for a in self.record['artifacts']]}
        self.runs={'total_count':2,'workflow_runs':[{'id':i,'path':h.WORKFLOW,'event':'workflow_dispatch'}
                   for i in [self.record['run'],self.identity['run']]]}

    def request(self,url,token):
        if '/jobs?' in url:return self.jobs
        if '/artifacts?' in url:return self.artifacts
        if '/workflows/' in url:return self.runs
        return self.run

    def verify(self):return h.verify_predecessor(self.identity,'synthetic',self.request,record=self.record)

    def test_exact_terminal_predecessor_and_first_successor(self):
        self.assertEqual(self.verify()['generation'],1)

    def test_readiness_requires_no_dispatched_successor(self):
        self.identity['mode']='readiness'
        with self.assertRaises(h.p.Invalid):self.verify()
        self.runs['workflow_runs'].pop();self.runs['total_count']=1
        self.assertEqual(self.verify()['run'],self.record['run'])

    def test_no_second_successor_even_on_different_source(self):
        self.identity.update(run=self.identity['run']+1,source='b'*40)
        with self.assertRaises(h.p.Invalid):self.verify()

    def test_wrong_run_source_attempt_or_disposition_rejected(self):
        for key,value in [('head_sha','b'*40),('head_branch','other'),('path',h.READINESS_WORKFLOW),
                          ('event','push'),('run_attempt',2),('status','in_progress'),('conclusion','success')]:
            original=self.run.copy();self.run[key]=value
            with self.subTest(key=key),self.assertRaises(h.p.Invalid):self.verify()
            self.run=original

    def test_guardian_must_have_completed_successfully(self):
        for change in [{'status':'in_progress'},{'conclusion':'failure'},{'run_id':1},{'name':'unexpected'}]:
            original=copy.deepcopy(self.jobs);self.jobs['jobs'][1].update(change)
            with self.subTest(change=change),self.assertRaises(h.p.Invalid):self.verify()
            self.jobs=original

    def test_changed_expired_or_foreign_artifact_rejected(self):
        for change in [{'expired':True},{'digest':'sha256:'+'0'*64},{'id':1},{'name':'other'},
                       {'size_in_bytes':1048577},{'workflow_run':dict(self.artifacts['artifacts'][0]['workflow_run'],head_repository_id=1)}]:
            original=copy.deepcopy(self.artifacts);self.artifacts['artifacts'][0].update(change)
            with self.subTest(change=change),self.assertRaises(h.p.Invalid):self.verify()
            self.artifacts=original

    def test_incomplete_inventories_rejected(self):
        for collection in [self.jobs,self.artifacts,self.runs]:
            original=collection['total_count'];collection['total_count']+=1
            with self.assertRaises(h.p.Invalid):self.verify()
            collection['total_count']=original

    def test_predecessor_does_not_allow_unknown_effect_or_arbitrary_generation(self):
        for key,value in [('generation',2),('target','other'),('attempt',2),('source',self.identity['source']),
                          ('run',self.identity['run']),('failure','unknown'),('guardian_action','send'),('guardian_reason','qualified_observation')]:
            original=copy.deepcopy(self.record);self.record[key]=value
            with self.subTest(key=key),self.assertRaises(h.p.Invalid):self.verify()
            self.record=original

    def test_predecessor_rejection_prevents_any_database_read(self):
        with patch.object(h,'verify_source'),patch.object(h,'verify_predecessor',side_effect=h.p.Invalid('predecessor_not_terminal')),patch.object(h,'verify_runtime') as runtime,patch.object(h,'read_state') as read:
            with self.assertRaises(h.p.Invalid):h.prepare(None,self.identity,'synthetic','synthetic')
            runtime.assert_not_called();read.assert_not_called()


if __name__=='__main__':unittest.main()
