\set ON_ERROR_STOP on
BEGIN;
CREATE EXTENSION IF NOT EXISTS pgtap WITH SCHEMA extensions;
SELECT extensions.no_plan();
-- An imported baseline owns ordinal 1; ordinary children freeze full results.
INSERT INTO auth.users(id,aud,role,email,raw_app_meta_data,raw_user_meta_data,created_at,updated_at)
VALUES('00000000-0000-4000-8000-00000000fb01','authenticated','authenticated','saved-species@example.invalid','{}','{}',now(),now());
INSERT INTO public.scan_ingestion_jobs(scan_id,user_id,status,stage,terminal_reason_code)
VALUES('00000000-0000-4000-8000-00000000fb11','00000000-0000-4000-8000-00000000fb01','failed_terminal','server_replay_limit_reached','replay_exhausted');
INSERT INTO public.scans(id,user_id,image_storage_urls,ai_confidence_score,is_biological_subject,inference_tier,geoprivacy)
VALUES('00000000-0000-4000-8000-00000000fb11','00000000-0000-4000-8000-00000000fb01',ARRAY['https://example.invalid/legacy.jpg'],0.9,TRUE,'flash','private');
UPDATE internal.observation_history_rollout SET reader_enabled=TRUE,enrollment_enabled=TRUE,saved_import_enabled=TRUE,state_reader_enabled=TRUE,
 rejection_api_enabled=TRUE,confirmation_api_enabled=TRUE,confirmation_undo_api_enabled=TRUE,selection_enabled=TRUE,selection_api_enabled=TRUE;
SELECT set_config('request.jwt.claims','{"sub":"00000000-0000-4000-8000-00000000fb01","role":"authenticated"}',TRUE);
SET LOCAL ROLE authenticated;
SELECT public.enroll_owned_observation_history('00000000-0000-4000-8000-00000000fb11',9);
RESET ROLE;
CREATE TEMP TABLE children(analysis UUID PRIMARY KEY,patch JSONB);
INSERT INTO children VALUES
 ('00000000-0000-4000-8000-00000000fb31','{"scientific_name":"Savedfixture ordinary","common_name":"Saved fixture"}'),
 ('00000000-0000-4000-8000-00000000fb32','{"scientific_name":"Savedfixture ordinary","is_biological_subject":false}'),
 ('00000000-0000-4000-8000-00000000fb33','{"scientific_name":null}'),
 ('00000000-0000-4000-8000-00000000fb34','{"scientific_name":" Savedfixture padded"}'),
 ('00000000-0000-4000-8000-00000000fb35',jsonb_build_object('scientific_name','Savedfixture long','common_name',repeat('n',161)));
INSERT INTO internal.observation_analysis_results(analysis_id,observation_id,ordinal,source_analysis_id,request_digest,result_snapshot,evidence_manifest,completed_at)
SELECT c.analysis,r.observation_id,1+row_number() OVER (ORDER BY c.analysis),r.analysis_id,repeat('c',64),r.result_snapshot||c.patch,'{"schema_version":1,"captured_media":[]}',now()
FROM children c CROSS JOIN internal.observation_analysis_results r WHERE r.observation_id='00000000-0000-4000-8000-00000000fb11' AND r.ordinal=1;
INSERT INTO internal.observation_analysis_authorities(observation_id,analysis_id,review_snapshot)
SELECT a.observation_id,c.analysis,a.review_snapshot FROM children c CROSS JOIN internal.observation_analysis_authorities a WHERE a.observation_id='00000000-0000-4000-8000-00000000fb11';
CREATE TEMP TABLE cases(id TEXT PRIMARY KEY,request JSONB,response JSONB);
INSERT INTO cases(id,request) SELECT right(analysis::TEXT,4),jsonb_build_object('schema_version',1,'observation_id','00000000-0000-4000-8000-00000000fb11','analysis_id',analysis,
 'operation_id',gen_random_uuid(),'expected_observation_revision',1,'expected_review_revision',0,'action','confirm_primary','scientific_name',NULL) FROM children;
INSERT INTO cases(id,request) SELECT 'imported',request||jsonb_build_object('analysis_id',(SELECT analysis_id FROM internal.observation_analysis_results
 WHERE observation_id='00000000-0000-4000-8000-00000000fb11' AND ordinal=1)) FROM cases WHERE id='fb31';
INSERT INTO cases(id,request) SELECT 'named',request||'{"action":"confirm_name","scientific_name":"Savedfixture other"}' FROM cases WHERE id='fb31';
GRANT ALL ON cases TO service_role,authenticated;

SELECT extensions.ok(NOT has_function_privilege('service_role','internal.observation_saved_species_name(jsonb,jsonb)','EXECUTE')
 AND NOT has_function_privilege('authenticated','internal.observation_saved_species_name(jsonb,jsonb)','EXECUTE')
 AND NOT has_function_privilege('anon','internal.observation_saved_species_name(jsonb,jsonb)','EXECUTE'),'saved-name resolver is private');
SELECT extensions.is(internal.observation_saved_species_name('{"scientific_name":"A b","identification_provenance":{"schema":"merian_identify_primary_v1"}}','{"schema_version":9}'),NULL::TEXT,'a missing required primary never falls back');
SELECT extensions.is(internal.observation_saved_species_name('{"scientific_name":"A b","primary_identification":{"resolution":"genus"}}','{"schema_version":9}'),NULL::TEXT,'an explicit primary owns its own rank');
SELECT extensions.is(internal.observation_saved_species_name('{"scientific_name":"A b"}','{"schema_version":3}'),NULL::TEXT,'imported evidence has no trusted frozen name');
SELECT extensions.is(internal.observation_saved_species_name('{"scientific_name":"A b"}','{}'),NULL::TEXT,'unversioned evidence fails closed');
SELECT extensions.is(internal.observation_saved_species_name('{"scientific_name":"A b","primary_identification":null}',jsonb_build_object('schema_version',v)),'A b','ordinary manifest '||v||' resolves its frozen name') FROM unnest(ARRAY[1,2,4,5,6,7,8,9]) v;

SELECT set_config('request.jwt.claims','{"role":"service_role"}',TRUE);
SET LOCAL ROLE service_role;
SELECT extensions.throws_ok(format('SELECT public.prepare_observation_analysis_confirmation(%L,%L,18)','00000000-0000-4000-8000-00000000fb01',request),'22023',
 CASE id WHEN 'fb32' THEN 'invalid_identification_review' WHEN 'fb34' THEN 'invalid_analysis_history' ELSE 'species_review_requires_primary' END,'refused: '||id)
 FROM cases WHERE id IN ('fb32','fb33','fb34','imported','named') ORDER BY id;
UPDATE cases SET response=public.prepare_observation_analysis_confirmation('00000000-0000-4000-8000-00000000fb01',request,18) WHERE id='fb31';
SELECT extensions.is((SELECT response->>'scientific_name' FROM cases WHERE id='fb31'),'Savedfixture ordinary','verification query is the frozen saved name');
-- A name that is not an accepted species, such as a genus, changes nothing.
UPDATE cases SET response=public.complete_observation_analysis_confirmation('00000000-0000-4000-8000-00000000fb01',request,18,'Savedfixture ordinary',NULL) WHERE id='fb31';
SELECT extensions.is((SELECT response#>>'{receipt,outcome}' FROM cases WHERE id='fb31'),'not_verified','unverified saved name is not confirmed');
RESET ROLE;
SELECT extensions.ok((SELECT review_revision=0 AND review_snapshot->>'user_review_state'='unreviewed' FROM internal.observation_analysis_authorities WHERE analysis_id='00000000-0000-4000-8000-00000000fb31'),'unverified name leaves the review untouched');

-- Select the ordinary child, then confirm it: the active projection must follow.
SELECT set_config('request.jwt.claims','{"sub":"00000000-0000-4000-8000-00000000fb01","role":"authenticated"}',TRUE);
SET LOCAL ROLE authenticated;
SELECT public.select_owned_observation_analysis((request-ARRAY['action','scientific_name'])||jsonb_build_object('operation_id',gen_random_uuid()),18) FROM cases WHERE id='fb31';
RESET ROLE;
INSERT INTO cases(id,request) SELECT 'confirm',request||jsonb_build_object('operation_id','00000000-0000-4000-8000-00000000fb41','expected_observation_revision',2) FROM cases WHERE id='fb31';
SELECT set_config('request.jwt.claims','{"role":"service_role"}',TRUE);
SET LOCAL ROLE service_role;
SELECT public.prepare_observation_analysis_confirmation('00000000-0000-4000-8000-00000000fb01',request,18) FROM cases WHERE id='confirm';
UPDATE cases SET response=public.complete_observation_analysis_confirmation('00000000-0000-4000-8000-00000000fb01',request,18,'Savedfixture ordinary',
 '{"scientific_name":"Savedfixture ordinary","gbif_taxon_key":987699792,"rank":"SPECIES","status":"ACCEPTED","kingdom":"Plantae"}') WHERE id='confirm';
SELECT extensions.is((SELECT response#>>'{receipt,outcome}' FROM cases WHERE id='confirm'),'applied','verified saved name is confirmed');
SELECT extensions.ok((SELECT public.complete_observation_analysis_confirmation('00000000-0000-4000-8000-00000000fb01',request,18,NULL,NULL)=response FROM cases WHERE id='confirm'),'confirmed retry replays its receipt');
RESET ROLE;
SELECT extensions.ok((SELECT review_snapshot->>'user_review_state'='ai_confirmed' AND review_snapshot->'user_confirmed_identification'='true'::JSONB
 AND review_snapshot->'user_identification_override'='null'::JSONB AND review_snapshot#>>'{confirmed_species_identity,scientific_name}'='Savedfixture ordinary'
 AND review_snapshot#>'{ai_identification_review,origin_identification}'='{"scientific_name":"Savedfixture ordinary","common_name":"Saved fixture"}'::JSONB
 FROM internal.observation_analysis_authorities WHERE analysis_id='00000000-0000-4000-8000-00000000fb31'),'authority records the confirmation and its frozen origin');
SELECT extensions.ok((SELECT h.active_projection->>'species_id'=a.review_snapshot->>'confirmed_species_id' AND h.active_projection->>'pending_review'='false'
 FROM internal.observation_histories h JOIN internal.observation_analysis_authorities a ON a.analysis_id=h.selected_analysis_id
 WHERE h.observation_id='00000000-0000-4000-8000-00000000fb11'),'selected projection carries the confirmed species');

-- Undo, reject and confirm again use the ordinary review owners.
INSERT INTO cases(id,request) SELECT 'undo',(request-'scientific_name')||jsonb_build_object('operation_id',gen_random_uuid(),'action','undo_confirmation','undo_operation_id',request->>'operation_id','expected_observation_revision',3,'expected_review_revision',1) FROM cases WHERE id='confirm';
INSERT INTO cases(id,request) SELECT 'reject',request||jsonb_build_object('operation_id',gen_random_uuid(),'action','reject','undo_operation_id',NULL,'expected_observation_revision',4,'expected_review_revision',2) FROM cases WHERE id='undo';
INSERT INTO cases(id,request) SELECT 'again',request||jsonb_build_object('operation_id',gen_random_uuid(),'expected_observation_revision',5,'expected_review_revision',3) FROM cases WHERE id='confirm';
SELECT set_config('request.jwt.claims','{"sub":"00000000-0000-4000-8000-00000000fb01","role":"authenticated"}',TRUE);
SET LOCAL ROLE authenticated;
SELECT extensions.is((SELECT public.get_owned_observation_confirmation_undo(request-ARRAY['operation_id','action','undo_operation_id'],18)->>'confirmation_action' FROM cases WHERE id='undo'),'confirm_primary','Undo is offered for a saved-name confirmation');
UPDATE cases SET response=public.review_owned_observation_analysis(request,18) WHERE id='undo';
SELECT extensions.is((SELECT response->>'outcome' FROM cases WHERE id='undo'),'applied','Undo applies');
UPDATE cases SET response=public.review_owned_observation_analysis(request,18) WHERE id='reject';
SELECT extensions.is((SELECT response->>'outcome' FROM cases WHERE id='reject'),'applied','Reject applies after Undo');
RESET ROLE;
SELECT set_config('request.jwt.claims','{"role":"service_role"}',TRUE);
SET LOCAL ROLE service_role;
SELECT public.prepare_observation_analysis_confirmation('00000000-0000-4000-8000-00000000fb01',request,18) FROM cases WHERE id='again';
UPDATE cases SET response=public.complete_observation_analysis_confirmation('00000000-0000-4000-8000-00000000fb01',request,18,'Savedfixture ordinary',
 '{"scientific_name":"Savedfixture ordinary","gbif_taxon_key":987699792,"rank":"SPECIES","status":"ACCEPTED","kingdom":"Plantae"}') WHERE id='again';
SELECT extensions.is((SELECT response#>>'{receipt,outcome}' FROM cases WHERE id='again'),'applied','explicit confirmation clears the rejection');
-- An overlong saved label cannot strand an otherwise valid confirmation.
UPDATE cases SET request=request||'{"expected_observation_revision":6}' WHERE id='fb35';
SELECT public.prepare_observation_analysis_confirmation('00000000-0000-4000-8000-00000000fb01',request,18) FROM cases WHERE id='fb35';
UPDATE cases SET response=public.complete_observation_analysis_confirmation('00000000-0000-4000-8000-00000000fb01',request,18,'Savedfixture long',
 '{"scientific_name":"Savedfixture long","gbif_taxon_key":987699793,"rank":"SPECIES","status":"ACCEPTED","kingdom":"Plantae"}') WHERE id='fb35';
SELECT extensions.is((SELECT response#>>'{receipt,outcome}' FROM cases WHERE id='fb35'),'applied','overlong common name is omitted from the origin');
RESET ROLE;
SELECT * FROM extensions.finish();
ROLLBACK;
