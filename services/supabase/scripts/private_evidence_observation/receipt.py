"""Strict V4 terminal receipt and canonical-settlement checks. No network I/O."""
import datetime,hashlib,json,re,math
LIMITS={'retired':5,'video_retired':7,'composition_retired':8,'retirement_failures':3,'claimed':1,'marked':1,'acknowledged':1}
UUID=re.compile(r'[0-9a-f]{8}-[0-9a-f]{4}-4[0-9a-f]{3}-[89ab][0-9a-f]{3}-[0-9a-f]{12}')
class Invalid(ValueError):pass
def need(ok,code):
 if not ok:raise Invalid(code)
def pairs(items):
 out={}
 for k,v in items:
  need(k not in out,'duplicate_key');out[k]=v
 return out
def timestamp(value):
 need(isinstance(value,str),'timestamp_type')
 # PostgreSQL JSON and text outputs use different legal UTC offset forms.
 # Python 3.9 accepts only three/six fractional digits and HH:MM offsets.
 need(re.fullmatch(r'[0-9]{4}-[0-9]{2}-[0-9]{2}[ T][0-9]{2}:[0-9]{2}:[0-9]{2}(?:\.[0-9]{1,6})?(?:Z|[+-][0-9]{2}(?::[0-9]{2})?)',value),'timestamp_shape')
 normalized=value.replace('Z','+00:00')
 if re.search(r'[+-][0-9]{2}$',normalized):normalized+=':00'
 normalized=re.sub(r'\.[0-9]{1,6}(?=[+-][0-9]{2}:[0-9]{2}$)',lambda m:m[0].ljust(7,'0'),normalized)
 try:v=datetime.datetime.fromisoformat(normalized)
 except ValueError:raise Invalid('timestamp_shape') from None
 need(v.tzinfo is not None,'timestamp_timezone');return v
def slot(w):
 r=w.get('pending_request_id');d=w.get('pending_dispatch_id')
 need((r is None)==(d is None),'unpaired_slot')
 if r is None:return None
 need(type(r) is int and 0<r<2**63 and isinstance(d,str) and UUID.fullmatch(d),'invalid_slot')
 return r,d
def parse(rows,dispatch,observed_at):
 need(isinstance(dispatch,str) and UUID.fullmatch(dispatch),'dispatch_shape')
 need(isinstance(rows,list) and len(rows)==1,'response_cardinality')
 row=rows[0];need(row.get('status_code')==200 and type(row.get('status_code')) is int and row.get('timed_out') is False and row.get('error_msg') in (None,''),'transport_not_success')
 raw=row.get('content');need(isinstance(raw,str) and 0<len(raw.encode())<=2048,'response_size')
 try:v=json.loads(raw,object_pairs_hook=pairs,parse_constant=lambda _: (_ for _ in ()).throw(Invalid('nonfinite_json')))
 except (ValueError,TypeError):raise Invalid('invalid_json') from None
 need(isinstance(v,dict) and set(v)=={'schema_version','dispatch_id',*LIMITS},'receipt_fields')
 need(type(v['schema_version']) is int and v['schema_version']==4 and v['dispatch_id']==dispatch,'receipt_identity')
 for k,n in LIMITS.items():need(type(v[k]) is int and 0<=v[k]<=n,'receipt_counter')
 need(v['retirement_failures']==0 and v['claimed']==v['marked']==v['acknowledged'],'incomplete_terminal')
 need(all(v[k]==0 for k in LIMITS),'nonempty_work_requires_inspection')
 created=timestamp(row.get('created'));need(created<=timestamp(observed_at),'future_response')
 return {'created':created.isoformat(),'body_sha256':hashlib.sha256(raw.encode()).hexdigest(),'dispatch_sha256':hashlib.sha256(dispatch.encode()).hexdigest(),'counts':{k:v[k] for k in LIMITS}}
def settled(w,original,receipt):
 current=slot(w)
 if current==original:return False
 need(current is None or (current[0]!=original[0] and current[1]!=original[1]),'reused_pending_identity')
 need(w.get('last_result')=='success' and w.get('last_http_status')==200 and type(w.get('consecutive_failures')) is int and w['consecutive_failures']==0,'canonical_result')
 need(type(w.get('last_receipt_schema_version')) is int and w['last_receipt_schema_version']==4,'canonical_schema')
 need(timestamp(w.get('last_completed_at'))==timestamp(receipt['created'])==timestamp(w.get('last_success_at')),'canonical_time')
 for k in LIMITS:need(type(w.get('last_'+k)) is int and w['last_'+k]==0,'canonical_counters')
 return True

def health(h,enabled):
 need(isinstance(h,dict) and set(h)=={'schema_version','generated_at','queue','retirement','worker','capture_stage'} and type(h['schema_version']) is int and h['schema_version']==2,'health_schema')
 timestamp(h['generated_at'])
 queue={'pending','claimable','deferred','live_claims','expired_claims','unknown_age','oldest_pending_age_seconds','oldest_due_age_seconds'}
 stage=queue|{'marker_failures'}
 retirement={'photo','audio','video','composition','orphan','objects','oldest_age_seconds','expired_bound_objects','expired_unretirable_objects'}
 for name,keys in (('queue',queue),('capture_stage',stage),('retirement',retirement)):
  v=h[name];need(isinstance(v,dict) and set(v)==keys,'health_counter_shape')
  for k,x in v.items():
   need(type(x) in (int,float) and math.isfinite(x) and x>=0,'health_counter_type')
   if not k.endswith('_seconds'):need(type(x) is int,'health_count_integer')
   if k!='expired_bound_objects':need(x==0,'health_due_work')
 w=h['worker'];keys={'enabled','cron_active','credentials_ready','admission_enabled','request_pending','request_age_seconds','last_result','consecutive_failures','last_receipt_schema_version','success_age_seconds','marker_success_age_seconds'}
 need(isinstance(w,dict) and set(w)==keys,'health_worker_shape')
 need(all(w[k] is enabled for k in ('enabled','cron_active','admission_enabled')) and w['credentials_ready'] is True and type(w['request_pending']) is bool,'health_controls')
 need(type(w['consecutive_failures']) is int and w['consecutive_failures']>=0 and isinstance(w['last_result'],str),'health_worker_state')
 need(w['last_receipt_schema_version'] is None or type(w['last_receipt_schema_version']) is int and w['last_receipt_schema_version'] in (2,3,4),'health_receipt_schema')
 for k in ('request_age_seconds','success_age_seconds','marker_success_age_seconds'):
  x=w[k];need(x is None or type(x) in (int,float) and math.isfinite(x) and x>=0,'health_age')
