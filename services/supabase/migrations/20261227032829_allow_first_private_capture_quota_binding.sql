SET lock_timeout='5s';
SET statement_timeout='2min';

-- The reservation core inserts the quota row and then binds its original
-- analysis in the same admission transaction. The private-capture guard treated
-- that first binding as an identity change, so no retained capture could reserve
-- funding. Permit exactly one NULL-to-scan binding of an unused reservation whose
-- request already is that scan. Every other identity change stays immutable, and
-- a consumed permit, stop, retirement, foreign owner or settled result still
-- denies it. Commitment continues to require the separate primary permit.
DO $patch$
DECLARE definition TEXT; anchor TEXT; replacement TEXT;
BEGIN
 definition:=pg_get_functiondef('internal.guard_private_capture_quota_state()'::regprocedure);
 anchor:=E'  OR NEW.operation IS DISTINCT FROM OLD.operation) THEN\n  RAISE EXCEPTION ''private_capture_dispatch_immutable'' USING ERRCODE=''55000''; END IF;';
 replacement:=E'  OR NEW.operation IS DISTINCT FROM OLD.operation)\n'
  || $body$  AND NOT (OLD.original_analysis_id IS NULL AND NEW.original_analysis_id=OLD.request_id
   AND NEW.id=OLD.id AND NEW.user_id=OLD.user_id AND NEW.request_id=OLD.request_id
   AND OLD.operation='scan_identification' AND NEW.operation=OLD.operation
   AND OLD.state='reserved' AND NEW.state='reserved'
   AND NEW.lease_token=OLD.lease_token AND NEW.attempt_count=OLD.attempt_count
   AND EXISTS(SELECT 1 FROM internal.ordinary_initial_evidence e WHERE e.scan_id=NEW.original_analysis_id
    AND e.owner_id=NEW.user_id AND e.private_capture_request_sha256 IS NOT NULL
    AND e.primary_dispatch_fence_version=1 AND e.allocated_at IS NOT NULL
    AND e.retired_at IS NULL AND e.sealed_at IS NULL AND e.accepted_result IS NULL)
   AND NOT EXISTS(SELECT 1 FROM internal.private_capture_primary_dispatch WHERE scan_id=NEW.original_analysis_id)
   AND NOT EXISTS(SELECT 1 FROM internal.capture_source_admission_stops WHERE scan_id=NEW.original_analysis_id)
   AND NOT EXISTS(SELECT 1 FROM internal.capture_source_admissions WHERE scan_id=NEW.original_analysis_id
    AND (retired_at IS NOT NULL OR owner_id IS DISTINCT FROM NEW.user_id))) THEN
$body$ || E'  RAISE EXCEPTION ''private_capture_dispatch_immutable'' USING ERRCODE=''55000''; END IF;';
 IF (length(definition)-length(replace(definition,anchor,'')))/length(anchor)<>1 THEN
  RAISE EXCEPTION 'private_capture_first_binding_guard_drift'; END IF;
 EXECUTE replace(definition,anchor,replacement);
END;
$patch$;

RESET statement_timeout;
RESET lock_timeout;
