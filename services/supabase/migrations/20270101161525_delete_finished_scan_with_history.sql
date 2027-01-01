SET lock_timeout = '5s';
SET statement_timeout = '2min';

-- Every finished private capture is enrolled in identification history, and
-- request_scan_deletion refuses enrolled scans because an old queued request
-- may be a replacement deletion. That left a person no way to delete a finished
-- scan. Keep that refusal for the old request and add one that names the intent:
-- the person asked to delete this scan with its whole history. Ownership, the
-- permanent tombstone and every other rule stay in one shared body.
DO $patch$
DECLARE
    definition TEXT := pg_catalog.PG_GET_FUNCTIONDEF('public.request_scan_deletion(uuid,uuid)'::pg_catalog.REGPROCEDURE);
    anchor TEXT;
    replacement TEXT;
BEGIN
    FOR anchor, replacement IN VALUES
        ('FUNCTION public.request_scan_deletion(p_scan_id uuid, p_user_id uuid)',
         'FUNCTION internal.request_scan_deletion(p_scan_id uuid, p_user_id uuid, p_includes_history boolean)'),
        (E'    IF EXISTS (\n        SELECT 1 FROM internal.observation_histories',
         E'    IF p_includes_history IS NOT TRUE AND EXISTS (\n        SELECT 1 FROM internal.observation_histories')
    LOOP
        IF (pg_catalog.LENGTH(definition) - pg_catalog.LENGTH(pg_catalog.REPLACE(definition, anchor, '')))
            <> pg_catalog.LENGTH(anchor) THEN
            RAISE EXCEPTION 'scan deletion routine drift';
        END IF;
        definition := pg_catalog.REPLACE(definition, anchor, replacement);
    END LOOP;
    EXECUTE definition;
END;
$patch$;
REVOKE ALL ON FUNCTION internal.request_scan_deletion(UUID, UUID, BOOLEAN)
    FROM PUBLIC, anon, authenticated, service_role;
COMMENT ON FUNCTION internal.request_scan_deletion(UUID, UUID, BOOLEAN) IS
    'Owner verification, terminal settlement and permanent scan-generation fence before media erasure. Retained history is refused unless the caller states that it is included.';

CREATE OR REPLACE FUNCTION public.request_scan_deletion(
    p_scan_id UUID,
    p_user_id UUID
)
RETURNS TEXT
LANGUAGE PLPGSQL
SECURITY DEFINER
SET search_path = ''
SET statement_timeout = '10s'
AS $$
BEGIN
    PERFORM internal.require_service_role();
    RETURN internal.request_scan_deletion(p_scan_id, p_user_id, FALSE);
END;
$$;
REVOKE ALL ON FUNCTION public.request_scan_deletion(UUID, UUID)
    FROM PUBLIC, anon, authenticated, service_role;
GRANT EXECUTE ON FUNCTION public.request_scan_deletion(UUID, UUID)
    TO service_role;

CREATE FUNCTION public.request_observation_deletion(
    p_scan_id UUID,
    p_user_id UUID
)
RETURNS TEXT
LANGUAGE PLPGSQL
SECURITY DEFINER
SET search_path = ''
SET statement_timeout = '10s'
AS $$
BEGIN
    PERFORM internal.require_service_role();
    RETURN internal.request_scan_deletion(p_scan_id, p_user_id, TRUE);
END;
$$;
REVOKE ALL ON FUNCTION public.request_observation_deletion(UUID, UUID)
    FROM PUBLIC, anon, authenticated, service_role;
GRANT EXECUTE ON FUNCTION public.request_observation_deletion(UUID, UUID)
    TO service_role;
COMMENT ON FUNCTION public.request_observation_deletion(UUID, UUID) IS
    'Service-only. The verified owner explicitly deletes one scan together with its identification history. Same fence and answers as request_scan_deletion, without its history refusal.';

INSERT INTO internal.privileged_routine_grants (role_name, routine_signature, purpose)
VALUES (
    'service_role',
    'public.request_observation_deletion(uuid,uuid)',
    'Fence one owned scan for erasure after its owner explicitly asked to delete it with its identification history.'
);

RESET statement_timeout;
RESET lock_timeout;
