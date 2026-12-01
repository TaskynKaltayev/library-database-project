SELECT l.loan_id, m.first_name || ' ' || m.last_name AS member,
       l.copy_id, l.due_date, l.return_date, c.status AS copy_status
FROM loans l
JOIN members m ON m.member_id = l.member_id
JOIN book_copies c ON c.copy_id = l.copy_id
WHERE l.loan_id IN (1, 2, 18)
ORDER BY l.loan_id;

BEGIN;
UPDATE loans SET return_date = '2026-12-01' WHERE loan_id IN (1, 2);
UPDATE book_copies SET status = 'available' WHERE copy_id IN (2, 5);
UPDATE loans SET return_date = '2026-12-01' WHERE loan_id = 18;
UPDATE book_copies SET status = 'available' WHERE copy_id = 7;

SELECT l.loan_id, m.first_name || ' ' || m.last_name AS member,
       l.copy_id, l.due_date, l.return_date, c.status AS copy_status
FROM loans l
JOIN members m ON m.member_id = l.member_id
JOIN book_copies c ON c.copy_id = l.copy_id
WHERE l.loan_id IN (1, 2, 18)
ORDER BY l.loan_id;

ROLLBACK;

SELECT l.loan_id, m.first_name || ' ' || m.last_name AS member,
       l.copy_id, l.due_date, l.return_date, c.status AS copy_status
FROM loans l
JOIN members m ON m.member_id = l.member_id
JOIN book_copies c ON c.copy_id = l.copy_id
WHERE l.loan_id IN (1, 2, 18)
ORDER BY l.loan_id;

BEGIN;
UPDATE loans SET return_date = '2026-12-01' WHERE loan_id IN (1, 2);
UPDATE book_copies SET status = 'available' WHERE copy_id IN (2, 5);
SAVEPOINT before_loan18;
UPDATE loans SET return_date = '2026-12-01' WHERE loan_id = 18;
UPDATE book_copies SET status = 'available' WHERE copy_id = 7;

SELECT l.loan_id, m.first_name || ' ' || m.last_name AS member,
       l.copy_id, l.due_date, l.return_date, c.status AS copy_status
FROM loans l
JOIN members m ON m.member_id = l.member_id
JOIN book_copies c ON c.copy_id = l.copy_id
WHERE l.loan_id IN (1, 2, 18)
ORDER BY l.loan_id;

ROLLBACK TO SAVEPOINT before_loan18;

SELECT l.loan_id, m.first_name || ' ' || m.last_name AS member,
       l.copy_id, l.due_date, l.return_date, c.status AS copy_status
FROM loans l
JOIN members m ON m.member_id = l.member_id
JOIN book_copies c ON c.copy_id = l.copy_id
WHERE l.loan_id IN (1, 2, 18)
ORDER BY l.loan_id;

COMMIT;

SELECT l.loan_id, m.first_name || ' ' || m.last_name AS member,
       l.copy_id, l.due_date, l.return_date, c.status AS copy_status
FROM loans l
JOIN members m ON m.member_id = l.member_id
JOIN book_copies c ON c.copy_id = l.copy_id
WHERE l.loan_id IN (1, 2, 18)
ORDER BY l.loan_id;
