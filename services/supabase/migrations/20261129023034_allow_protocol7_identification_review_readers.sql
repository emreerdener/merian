-- I7 retains the I6 review representation. Admit both explicit capabilities
-- without changing row visibility, grants, review state or provider rollout.
DO $migration$
DECLARE
    definition TEXT;
    old_predicate CONSTANT TEXT := 'headers ->> ''x-merian-identification-protocol'' = ''6''';
BEGIN
    SELECT pg_catalog.PG_GET_FUNCTIONDEF(
        'internal.require_identification_review_reader(jsonb)'::REGPROCEDURE
    ) INTO definition;
    IF (pg_catalog.LENGTH(definition) - pg_catalog.LENGTH(
        pg_catalog.REPLACE(definition, old_predicate, '')
    )) / pg_catalog.LENGTH(old_predicate) <> 1 THEN
        RAISE EXCEPTION 'identification_review_reader_source_drift';
    END IF;
    EXECUTE pg_catalog.REPLACE(definition,
        old_predicate,
        'headers ->> ''x-merian-identification-protocol'' IN (''6'', ''7'')');
END;
$migration$;
