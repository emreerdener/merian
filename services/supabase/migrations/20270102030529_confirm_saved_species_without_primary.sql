SET lock_timeout = '5s';
SET statement_timeout = '2min';

-- Ordinary results freeze their whole identification but no explicit primary
-- record. Let the owner confirm that frozen name; verification still decides
-- whether it is an accepted species. Imported results have no frozen name.
CREATE FUNCTION internal.observation_saved_species_name(p_result JSONB,p_manifest JSONB)
RETURNS TEXT LANGUAGE SQL IMMUTABLE SECURITY INVOKER SET search_path='' AS $$
    SELECT CASE
        WHEN NULLIF(p_result->'primary_identification','null'::JSONB) IS NULL
            AND p_result#>>'{identification_provenance,schema}' IS DISTINCT FROM 'merian_identify_primary_v1'
            AND p_manifest->'schema_version'<>'3'::JSONB
            AND pg_catalog.jsonb_typeof(p_result->'scientific_name')='string'
        THEN p_result->>'scientific_name'
    END;
$$;
REVOKE ALL ON FUNCTION internal.observation_saved_species_name(JSONB,JSONB) FROM PUBLIC,anon,authenticated,service_role;

-- Exact predicates only; fail if the confirmation owner has drifted. Named and
-- candidate corrections keep requiring an explicit primary.
DO $patch$
DECLARE change RECORD; definition TEXT;
BEGIN
    FOR change IN SELECT * FROM (VALUES
        ($old$        IF NULLIF(evidence.result_snapshot->'primary_identification','null'::JSONB) IS NULL THEN$old$,
         $new$        name := internal.observation_saved_species_name(evidence.result_snapshot,evidence.evidence_manifest);
        origin := CASE WHEN name IS NOT NULL THEN pg_catalog.jsonb_build_object('scientific_name',name,
            'common_name',CASE WHEN pg_catalog.octet_length(evidence.result_snapshot->>'common_name')<=160
                THEN evidence.result_snapshot->>'common_name' END) END;
        IF NULLIF(evidence.result_snapshot->'primary_identification','null'::JSONB) IS NULL
            AND (name IS NULL OR p_request->>'action'<>'confirm_primary') THEN$new$),
        ($old$        IF p_request->>'action'='confirm_primary' THEN$old$,
         $new$        IF origin IS NOT NULL THEN NULL; -- The frozen ordinary name is already chosen.
        ELSIF p_request->>'action'='confirm_primary' THEN$new$),
        ($old$origin := COALESCE(review->'origin_identification',pg_catalog.jsonb_build_object($old$,
         $new$origin := COALESCE(review->'origin_identification',origin,pg_catalog.jsonb_build_object($new$)
    ) AS changes(anchor,replacement) LOOP
        definition:=pg_catalog.pg_get_functiondef(pg_catalog.to_regprocedure(
            'internal.confirm_observation_analysis(uuid,jsonb,integer,boolean,text,jsonb)'));
        IF definition IS NULL
            OR (length(definition)-length(replace(definition,change.anchor,'')))/length(change.anchor)<>1 THEN
            RAISE EXCEPTION 'saved_species_confirmation_source_drift: %',change.anchor; END IF;
        EXECUTE replace(definition,change.anchor,change.replacement);
    END LOOP;
END;
$patch$;

NOTIFY pgrst, 'reload schema';
RESET statement_timeout;
RESET lock_timeout;
