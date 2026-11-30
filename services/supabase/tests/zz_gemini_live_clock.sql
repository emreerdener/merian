\set ON_ERROR_STOP on
BEGIN;
CREATE EXTENSION IF NOT EXISTS pgtap WITH SCHEMA extensions;
SELECT extensions.plan(4);
-- This catalog deliberately does not install the historical fixture clock.
SELECT extensions.ok(
 position('pg_catalog.clock_timestamp()' in pg_get_functiondef('internal.gemini_dispatch_open(text,bigint)'::regprocedure))>0,
 'historical catalog transactions restore the production dispatch clock');
SELECT extensions.ok(internal.gemini_dispatch_open_at('gemini-2.5-flash',0,TIMESTAMPTZ '2026-11-29 23:59:59.999+00'),
 'historical legacy admission remains testable before cutoff');
SELECT extensions.ok(NOT internal.gemini_dispatch_open_at('gemini-2.5-flash',0,TIMESTAMPTZ '2026-11-30 00:00:00+00'),
 'legacy admission closes exactly at cutoff');
CREATE TEMP TABLE live_dispatch_clock(before_call TIMESTAMPTZ,actual BOOLEAN,after_call TIMESTAMPTZ);
DO $$ DECLARE before_call TIMESTAMPTZ; actual BOOLEAN; BEGIN
 before_call:=pg_catalog.clock_timestamp();
 actual:=internal.gemini_dispatch_open('gemini-2.5-flash',0);
 INSERT INTO live_dispatch_clock VALUES(before_call,actual,pg_catalog.clock_timestamp());
END $$;
SELECT extensions.ok((SELECT actual IS NOT NULL AND CASE WHEN actual
 THEN before_call<TIMESTAMPTZ '2026-11-30 00:00:00+00'
 ELSE after_call>=TIMESTAMPTZ '2026-11-30 00:00:00+00' END FROM live_dispatch_clock),
 'real legacy dispatch follows current time, including a call spanning cutoff');
SELECT * FROM extensions.finish();
ROLLBACK;
