SELECT table_name
FROM information_schema.tables
WHERE table_schema = 'public'
ORDER BY table_name;

SELECT 'books' AS table_name, count(*) AS row_count FROM books
UNION ALL SELECT 'book_copies' AS table_name, count(*) AS row_count FROM book_copies
UNION ALL SELECT 'authors' AS table_name, count(*) AS row_count FROM authors
UNION ALL SELECT 'book_authors' AS table_name, count(*) AS row_count FROM book_authors
UNION ALL SELECT 'publishers' AS table_name, count(*) AS row_count FROM publishers
UNION ALL SELECT 'genres' AS table_name, count(*) AS row_count FROM genres
UNION ALL SELECT 'branches' AS table_name, count(*) AS row_count FROM branches
UNION ALL SELECT 'staff' AS table_name, count(*) AS row_count FROM staff
UNION ALL SELECT 'members' AS table_name, count(*) AS row_count FROM members
UNION ALL SELECT 'loans' AS table_name, count(*) AS row_count FROM loans
UNION ALL SELECT 'reservations' AS table_name, count(*) AS row_count FROM reservations
UNION ALL SELECT 'fines' AS table_name, count(*) AS row_count FROM fines;

SELECT loan_id, copy_id, member_id, loan_date, due_date, return_date
FROM loans
WHERE loan_id IN (1, 2, 18);

SELECT datname, pg_size_pretty(pg_database_size(datname)) AS size
FROM pg_database
WHERE datname IN ('library', 'library_restored');
