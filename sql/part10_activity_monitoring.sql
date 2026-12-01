SELECT datname, pid, usename, application_name, client_addr, state, backend_type, query
FROM pg_stat_activity
WHERE datname = 'library';

SELECT pid, usename, datname, application_name, state, query
FROM pg_stat_activity
WHERE state = 'active';

SELECT datname, numbackends, xact_commit, xact_rollback, blks_read, blks_hit,
       tup_returned, tup_fetched, tup_inserted, tup_updated, tup_deleted, deadlocks
FROM pg_stat_database
WHERE datname = 'library';

SELECT datname, xact_commit, xact_rollback,
       round(xact_rollback * 100.0 / NULLIF(xact_commit + xact_rollback, 0), 2) AS rollback_percent
FROM pg_stat_database
WHERE datname IS NOT NULL
ORDER BY xact_commit DESC;

SELECT relname, seq_scan, seq_tup_read, idx_scan, idx_tup_fetch, n_tup_ins,
       n_tup_upd, n_tup_del, n_live_tup, n_dead_tup, last_autoanalyze
FROM pg_stat_all_tables
WHERE schemaname = 'public' AND relname = 'loans';

SELECT relname, n_tup_upd, n_tup_hot_upd, n_tup_ins, n_tup_del
FROM pg_stat_all_tables
WHERE schemaname = 'public'
ORDER BY n_tup_upd DESC;

SELECT schemaname, relname, indexrelname, idx_scan, last_idx_scan, idx_tup_read, idx_tup_fetch
FROM pg_stat_all_indexes
WHERE indexrelname = 'idx_loans_member';

SELECT relname, indexrelname, idx_scan, idx_tup_read, idx_tup_fetch
FROM pg_stat_all_indexes
WHERE schemaname = 'public'
ORDER BY idx_scan DESC
LIMIT 10;
