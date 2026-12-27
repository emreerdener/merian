SET lock_timeout='5s';
SET statement_timeout='2min';

-- One primary permit per capture stops duplicate provider calls, but it also
-- made a failed call permanent: the reservation could never leave 'committed',
-- so the observation could be neither finished nor tried again. Give up a permit
-- only while its exact attempt left no accepted result. The invocation, receipt
-- and usage rows of every attempt remain, and bound the number of attempts.
CREATE FUNCTION internal.release_private_capture_permit(p_scan UUID,p_owner UUID,p_reservation UUID,p_attempt INTEGER)
RETURNS BOOLEAN LANGUAGE plpgsql SET search_path='' AS $function$
DECLARE evidence internal.ordinary_initial_evidence; permit internal.private_capture_primary_dispatch;
 quota internal.ai_quota_reservations;
BEGIN
 -- Callers hold owner -> scan. Evidence and reservation follow the established
 -- dispatch order; quota writers never wait for the scan lock.
 SELECT * INTO evidence FROM internal.ordinary_initial_evidence WHERE scan_id=p_scan FOR UPDATE;
 IF NOT FOUND OR evidence.owner_id IS DISTINCT FROM p_owner OR evidence.private_capture_request_sha256 IS NULL
  OR evidence.accepted_result IS NOT NULL OR evidence.sealed_at IS NOT NULL OR evidence.retired_at IS NOT NULL
  OR EXISTS(SELECT 1 FROM public.scans WHERE id=p_scan)
  OR EXISTS(SELECT 1 FROM internal.scan_deletion_tombstones WHERE scan_id=p_scan)
  OR EXISTS(SELECT 1 FROM internal.capture_source_admission_stops WHERE scan_id=p_scan)
  OR EXISTS(SELECT 1 FROM internal.account_deletion_jobs WHERE user_id=p_owner) THEN RETURN FALSE; END IF;
 SELECT * INTO permit FROM internal.private_capture_primary_dispatch
  WHERE scan_id=p_scan AND owner_id=p_owner AND reservation_id=p_reservation AND attempt_count=p_attempt FOR UPDATE;
 IF NOT FOUND OR (SELECT count(*) FROM internal.identification_invocations WHERE scan_id=p_scan AND user_id=p_owner)>=3 THEN
  RETURN FALSE; END IF;
 SELECT * INTO quota FROM internal.ai_quota_reservations WHERE id=p_reservation FOR UPDATE;
 IF NOT FOUND OR quota.user_id IS DISTINCT FROM p_owner OR quota.original_analysis_id IS DISTINCT FROM p_scan
  OR quota.operation<>'scan_identification' OR quota.state<>'committed' OR quota.attempt_count<>p_attempt
  OR encode(extensions.digest(quota.lease_token::TEXT,'sha256'),'hex') IS DISTINCT FROM permit.lease_sha256 THEN RETURN FALSE; END IF;
 DELETE FROM internal.private_capture_primary_dispatch WHERE scan_id=p_scan;
 UPDATE internal.ai_quota_reservations SET state='failed',failed_at=clock_timestamp(),updated_at=clock_timestamp()
  WHERE id=quota.id;
 RETURN TRUE;
END;
$function$;
REVOKE ALL ON FUNCTION internal.release_private_capture_permit(UUID,UUID,UUID,INTEGER) FROM PUBLIC,anon,authenticated,service_role;

-- The live worker that owns the attempt reports that it ended without a result.
CREATE FUNCTION public.release_private_capture_attempt(p_owner UUID,p_reservation UUID,p_lease_token UUID,p_attempt_count INTEGER)
RETURNS BOOLEAN LANGUAGE plpgsql SECURITY DEFINER SET search_path='' SET statement_timeout='5s' AS $function$
DECLARE scan UUID;
BEGIN
 PERFORM internal.require_service_role();
 IF p_owner IS NULL OR p_reservation IS NULL OR p_lease_token IS NULL OR p_attempt_count IS NULL THEN
  RAISE EXCEPTION 'private_capture_attempt_invalid' USING ERRCODE='22023'; END IF;
 IF current_setting('transaction_isolation') NOT IN ('read committed','read uncommitted') THEN
  RAISE EXCEPTION 'analysis_history_current_snapshot_required' USING ERRCODE='25000'; END IF;
 -- Discovery only; ownership and the exact attempt are rechecked under lock.
 SELECT original_analysis_id INTO scan FROM internal.ai_quota_reservations
  WHERE id=p_reservation AND user_id=p_owner AND lease_token=p_lease_token AND attempt_count=p_attempt_count;
 IF scan IS NULL THEN RETURN FALSE; END IF;
 PERFORM id FROM public.users WHERE id=p_owner FOR UPDATE;
 IF NOT FOUND THEN RETURN FALSE; END IF;
 PERFORM pg_advisory_xact_lock(hashtextextended('merian-scan-ingestion:'||scan::TEXT,0));
 RETURN internal.release_private_capture_permit(scan,p_owner,p_reservation,p_attempt_count);
END;
$function$;
REVOKE ALL ON FUNCTION public.release_private_capture_attempt(UUID,UUID,UUID,INTEGER) FROM PUBLIC,anon,authenticated;
GRANT EXECUTE ON FUNCTION public.release_private_capture_attempt(UUID,UUID,UUID,INTEGER) TO service_role;
INSERT INTO internal.privileged_routine_grants(role_name,routine_signature,purpose) VALUES
 ('service_role','public.release_private_capture_attempt(uuid,uuid,uuid,integer)',
  'End one exact private capture attempt that left no result, allowing at most three provider attempts per observation; never deletes evidence or usage.');

-- A worker can stop without reporting. The app already asks for the completed
-- result before it resends, so an unfinished permit older than any worker's
-- lifetime is given up there. This also frees observations that are held today.
DO $patch$
DECLARE definition TEXT; anchor TEXT; replacement TEXT;
BEGIN
 definition:=pg_get_functiondef('public.recover_private_capture_completion(uuid,jsonb)'::regprocedure);
 anchor:=' IF saved.scan_id IS NULL OR saved.sealed_at IS NULL THEN RETURN NULL; END IF;';
 replacement:=$body$ IF saved.scan_id IS NOT NULL AND saved.sealed_at IS NULL AND saved.accepted_result IS NULL
  AND saved.generation IS NOT DISTINCT FROM generation
  AND current_setting('transaction_isolation') IN ('read committed','read uncommitted') THEN
  PERFORM internal.release_private_capture_permit(permit.scan_id,permit.owner_id,permit.reservation_id,permit.attempt_count)
   FROM internal.private_capture_primary_dispatch permit WHERE permit.scan_id=scan AND permit.owner_id=p_owner
    AND permit.permitted_at<=clock_timestamp()-interval '10 minutes';
 END IF;
$body$||anchor;
 IF (length(definition)-length(replace(definition,anchor,'')))/length(anchor)<>1 THEN
  RAISE EXCEPTION 'private_capture_recovery_drift'; END IF;
 EXECUTE replace(definition,anchor,replacement);
END;
$patch$;

NOTIFY pgrst,'reload schema';
RESET statement_timeout;
RESET lock_timeout;
