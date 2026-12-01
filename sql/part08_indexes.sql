EXPLAIN ANALYZE
SELECT loan_id, copy_id, loan_date, return_date
FROM loans
WHERE member_id = 4;

SET enable_seqscan = off;

EXPLAIN ANALYZE
SELECT loan_id, copy_id, loan_date, return_date
FROM loans
WHERE member_id = 4;

CREATE INDEX idx_loans_member ON loans (member_id);

EXPLAIN ANALYZE
SELECT loan_id, copy_id, loan_date, return_date
FROM loans
WHERE member_id = 4;

SET enable_seqscan = off;

EXPLAIN ANALYZE
SELECT loan_id, member_id, due_date
FROM loans
WHERE return_date IS NULL AND due_date < '2026-12-01';

CREATE INDEX idx_loans_open_due ON loans (due_date) WHERE return_date IS NULL;

EXPLAIN ANALYZE
SELECT loan_id, member_id, due_date
FROM loans
WHERE return_date IS NULL AND due_date < '2026-12-01';

SET enable_seqscan = off;

EXPLAIN ANALYZE
SELECT copy_id, branch_id, status
FROM book_copies
WHERE book_id = 6 AND status = 'available';

CREATE INDEX idx_copies_book_status ON book_copies (book_id, status);

EXPLAIN ANALYZE
SELECT copy_id, branch_id, status
FROM book_copies
WHERE book_id = 6 AND status = 'available';

SET enable_seqscan = off;

EXPLAIN ANALYZE
SELECT member_id, first_name, last_name
FROM members
WHERE lower(email) = 'aliya.n@mail.com';

CREATE INDEX idx_members_lower_email ON members (lower(email));

EXPLAIN ANALYZE
SELECT member_id, first_name, last_name
FROM members
WHERE lower(email) = 'aliya.n@mail.com';

SET enable_seqscan = off;

EXPLAIN ANALYZE
SELECT book_id, isbn, publication_year
FROM books
WHERE title = 'Crime and Punishment';

CREATE INDEX idx_books_title_hash ON books USING hash (title);

EXPLAIN ANALYZE
SELECT book_id, isbn, publication_year
FROM books
WHERE title = 'Crime and Punishment';
