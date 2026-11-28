"""Validate a trusted administrator attestation and its executable bindings.

The effective configuration variable is the human trust anchor. Audit reference
hashes/timestamps are attestations, not independently authenticated artifacts.
"""
import datetime
import hashlib
import json
import re
import hosted as h


def pairs(items):
    result={}
    for key,value in items:
        h.need(key not in result,'duplicate_approval_field')
        result[key]=value
    return result


def validate(raw, identity, intent_bytes, sources, sql_sha256):
    h.need(isinstance(raw,str) and 0<len(raw.encode())<=49152,'exact_approval_missing')
    value=json.loads(raw,object_pairs_hook=pairs)
    fields={'schema','approved','operation','target','source','run','attempt','guardian_job',
            'sql_sha256','intent_sha256','sources_sha256','proposal_sha256','tests_sha256','review_sha256',
            'tests_finished_at','reviewed_at','approved_at','user_approval_sha256','origin',
            'local_protection_delegated','exclusive_maintenance_window'}
    h.need(isinstance(value,dict) and set(value)==fields,'approval_schema')
    h.need(type(value['schema']) is int and value['schema']==1 and value['approved'] is True
           and value['operation']=='protective-pause-only' and value['guardian_job']=='guardian'
           and all(value[key]==identity[key] for key in ('source','target','run','attempt'))
           and type(value['run']) is int and type(value['attempt']) is int,'approval_identity')
    h.need(value['local_protection_delegated'] is True and value['exclusive_maintenance_window'] is True
           and value['origin'] in ('direct-user-message','user-question-reply'),'approval_scope')
    for key in ('sql_sha256','intent_sha256','sources_sha256','proposal_sha256','tests_sha256','review_sha256','user_approval_sha256'):
        h.need(isinstance(value[key],str) and re.fullmatch('[0-9a-f]{64}',value[key]) is not None,'approval_digest')
    h.need(value['sql_sha256']==sql_sha256 and value['intent_sha256']==h.digest(intent_bytes)
           and value['sources_sha256']==h.digest(json.dumps(sources,sort_keys=True).encode()),'approval_source_binding')
    h.need(h.p.timestamp(value['tests_finished_at'])<=h.p.timestamp(value['reviewed_at'])<=h.p.timestamp(value['approved_at'])<=datetime.datetime.now(datetime.timezone.utc),'approval_order')
    return {'sha256':h.digest(raw.encode()),'record':value}
