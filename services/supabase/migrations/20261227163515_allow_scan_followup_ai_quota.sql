SET lock_timeout='5s';
SET statement_timeout='2min';

-- The private-capture guard exists to admit one primary identification per
-- retained scan. It also matched every later AI request about that scan, so
-- Field Chat, enrichment and sharing checks could neither bind nor commit their
-- own reservations. Those operations have separate request identities, limits
-- and ownership checks and can never dispatch a primary identification. Leave
-- them to those owners; both identification operations, and any attempt to
-- change a reservation's operation, keep every existing rule.
DO $patch$
DECLARE definition TEXT; anchor TEXT;
BEGIN
 definition:=pg_get_functiondef('internal.guard_private_capture_quota_state()'::regprocedure);
 anchor:=E'  RETURN NEW;\n END IF;\n known:=EXISTS(';
 IF (length(definition)-length(replace(definition,anchor,'')))/length(anchor)<>1 THEN
  RAISE EXCEPTION 'private_capture_followup_guard_drift'; END IF;
 EXECUTE replace(definition,anchor,E'  RETURN NEW;\n END IF;\n'
  || $body$ IF NEW.operation=OLD.operation AND OLD.operation NOT IN ('scan_identification','scan_audio_identification') THEN
  RETURN NEW; END IF;
$body$ || E' known:=EXISTS(');
END;
$patch$;

RESET statement_timeout;
RESET lock_timeout;
