CREATE ROLE readers NOLOGIN CONNECTION LIMIT 100;
CREATE ROLE librarians NOLOGIN CREATEROLE;

CREATE USER alibek WITH PASSWORD 'alibek2026' VALID UNTIL '2027-01-15' IN ROLE readers;
CREATE USER madina WITH PASSWORD 'madina2026' VALID UNTIL '2027-02-20' IN ROLE readers;
CREATE USER aigerim WITH PASSWORD 'aigerim_lib' IN ROLE librarians;
CREATE USER daniyar WITH PASSWORD 'daniyar_lib' CONNECTION LIMIT 3 IN ROLE librarians;

SELECT r.rolname, r.rolcanlogin, r.rolcreaterole, r.rolconnlimit, r.rolvaliduntil,
       g.rolname AS member_of
FROM pg_roles r
LEFT JOIN pg_auth_members m ON m.member = r.oid
LEFT JOIN pg_roles g ON g.oid = m.roleid
WHERE r.rolname IN ('readers', 'librarians', 'alibek', 'madina', 'aigerim', 'daniyar')
ORDER BY member_of NULLS FIRST, r.rolname;
