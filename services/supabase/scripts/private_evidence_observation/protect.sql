BEGIN;
SET LOCAL lock_timeout='5s'; SET LOCAL statement_timeout='15s';
DO $protect$
DECLARE w jsonb; r jsonb; j jsonb; job_id bigint;
BEGIN
 SELECT to_jsonb(s) INTO STRICT w FROM internal.observation_evidence_worker_state s WHERE singleton FOR UPDATE;
 SELECT to_jsonb(s) INTO STRICT r FROM internal.observation_history_rollout s WHERE singleton FOR UPDATE;
 SELECT to_jsonb(s),jobid INTO STRICT j,job_id FROM cron.job s WHERE jobname='observation_evidence_erasure_every_minute';
 IF current_user<>'postgres' OR w->>'approved_project' IS DISTINCT FROM 'qlarqavoqhkuwzmevrmf'
 OR md5((j-'active')::text) IS DISTINCT FROM '678c4096f53dda779fcfc8698edd8fb2'
 THEN RAISE EXCEPTION 'v4_protect_identity_drift'; END IF;
 UPDATE internal.observation_evidence_worker_state SET enabled=false WHERE singleton;
 UPDATE internal.observation_history_rollout SET private_evidence_erasure_enabled=false WHERE singleton;
 PERFORM cron.alter_job(job_id,active:=false);
 IF (SELECT to_jsonb(s) FROM internal.observation_evidence_worker_state s WHERE singleton) IS DISTINCT FROM jsonb_set(w,'{enabled}','false'::jsonb)
 OR (SELECT to_jsonb(s) FROM internal.observation_history_rollout s WHERE singleton) IS DISTINCT FROM jsonb_set(r,'{private_evidence_erasure_enabled}','false'::jsonb)
 OR (SELECT to_jsonb(s) FROM cron.job s WHERE jobid=job_id) IS DISTINCT FROM jsonb_set(j,'{active}','false'::jsonb)
 THEN RAISE EXCEPTION 'v4_protect_postcondition'; END IF;
END;
$protect$;
COMMIT;
SELECT true AS protective_pause_acknowledged;
