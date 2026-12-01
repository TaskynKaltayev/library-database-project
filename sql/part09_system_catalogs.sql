SELECT rolname, rolsuper, rolinherit, rolcreaterole, rolcreatedb, rolcanlogin,
       rolconnlimit, rolvaliduntil, rolbypassrls, oid
FROM pg_roles
WHERE rolname = 'readers';

SELECT m.rolname AS member, g.rolname AS group_role, gr.rolname AS grantor
FROM pg_auth_members a
JOIN pg_roles g ON g.oid = a.roleid
JOIN pg_roles m ON m.oid = a.member
JOIN pg_roles gr ON gr.oid = a.grantor
WHERE g.rolname = 'readers';

SELECT grantor, grantee, table_name, privilege_type
FROM information_schema.role_table_grants
WHERE grantee = 'readers'
ORDER BY table_name;

SELECT oid, relname, relnamespace::regnamespace AS schema, relkind,
       relowner::regrole AS owner, reltuples, relpages, relhasindex,
       relrowsecurity, relnatts
FROM pg_class
WHERE relname = 'loans';

SELECT attnum, attname, atttypid::regtype AS data_type, attnotnull
FROM pg_attribute
WHERE attrelid = 17542 AND NOT attisdropped
ORDER BY attnum;

SELECT conname, contype, pg_get_constraintdef(oid) AS definition
FROM pg_constraint
WHERE conrelid = 17542;

SELECT i.indexname, i.indexdef, c.relkind, c.relpages
FROM pg_indexes i
JOIN pg_class c ON c.relname = i.indexname
WHERE i.tablename = 'loans';

SELECT has_table_privilege('readers', 'loans', 'SELECT') AS can_select,
       has_table_privilege('readers', 'loans', 'INSERT') AS can_insert,
       has_table_privilege('readers', 'loans', 'UPDATE') AS can_update;
