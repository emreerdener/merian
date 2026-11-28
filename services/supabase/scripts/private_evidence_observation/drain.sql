BEGIN TRANSACTION READ ONLY;
SET LOCAL statement_timeout='5s';
WITH activity AS MATERIALIZED (
 SELECT *,coalesce((state IS NULL AND xact_start IS NULL AND query IS NOT NULL
 AND query NOT IN ('<insufficient privilege>','<command string not enabled>')
 AND ((backend_type='pg_cron launcher'
 AND (SELECT extversion='1.6.4' FROM pg_extension WHERE extname='pg_cron')
 AND current_setting('cron.use_background_workers',true)='off')
 OR (backend_type='pg_net 0.19.5 worker'
 AND (SELECT extversion='0.19.5' FROM pg_extension WHERE extname='pg_net')))),false) AS classified_launcher
 FROM pg_stat_activity WHERE pid<>pg_backend_pid() AND (datname=current_database() OR datname IS NULL))
 SELECT current_setting('transaction_read_only')='on' AS read_only,
 clock_timestamp() AS observed_at,
 pg_has_role(current_user,'pg_read_all_stats','USAGE') AS full_stats,
 current_setting('track_activities')='on' AS tracking,
 (SELECT count(*) FROM activity WHERE datname=current_database() AND xact_start<='__CUTOFF__'::timestamptz) AS pre_cutoff_transactions,
 (SELECT count(*) FROM pg_prepared_xacts WHERE database=current_database()) AS prepared_transactions,
 (SELECT count(*) FROM activity WHERE datname=current_database() AND NOT classified_launcher AND
 (state IS NULL OR state='disabled' OR query IN ('<insufficient privilege>','<command string not enabled>')
 OR (state IN ('active','idle in transaction','idle in transaction (aborted)') AND xact_start IS NULL)
 OR state NOT IN ('active','idle','idle in transaction','idle in transaction (aborted)','fastpath function call')
 OR (state='fastpath function call' AND xact_start IS NULL))) AS unknown_database_activity,
 (SELECT count(*) FROM activity WHERE datname IS NULL AND
 (backend_type IS NULL OR backend_type NOT IN ('autovacuum launcher','background writer','checkpointer','walwriter','archiver','logical replication launcher') OR xact_start IS NOT NULL)) AS unknown_cluster_activity,
 (SELECT count(*) FROM activity WHERE classified_launcher) AS classified_launchers;

ROLLBACK;
