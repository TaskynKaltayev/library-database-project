SELECT fine_id, issue_date, amount,
       round(avg(amount) OVER (ORDER BY issue_date
             ROWS BETWEEN 2 PRECEDING AND CURRENT ROW), 2) AS moving_avg
FROM fines
ORDER BY issue_date;

SELECT loan_id, loan_date,
       count(*) OVER (ORDER BY loan_date
             RANGE BETWEEN INTERVAL '30 days' PRECEDING AND CURRENT ROW) AS loans_last_30_days
FROM loans
ORDER BY loan_date;

SELECT m.first_name || ' ' || m.last_name AS member, l.loan_date,
       lag(l.loan_date) OVER (PARTITION BY l.member_id ORDER BY l.loan_date) AS previous_loan,
       l.loan_date - lag(l.loan_date) OVER (PARTITION BY l.member_id ORDER BY l.loan_date) AS days_between
FROM loans l
JOIN members m ON m.member_id = l.member_id
ORDER BY member, l.loan_date;

SELECT copy_id, loan_id, loan_date, return_date,
       lead(loan_date) OVER (PARTITION BY copy_id ORDER BY loan_date) AS next_loan
FROM loans
ORDER BY copy_id, loan_date;

SELECT DISTINCT m.first_name || ' ' || m.last_name AS member,
       first_value(b.title) OVER (PARTITION BY l.member_id ORDER BY l.loan_date) AS first_book
FROM loans l
JOIN members m ON m.member_id = l.member_id
JOIN book_copies c ON c.copy_id = l.copy_id
JOIN books b ON b.book_id = c.book_id
ORDER BY member;

SELECT br.name AS branch, l.loan_id, l.loan_date,
       last_value(l.loan_date) OVER (PARTITION BY br.branch_id ORDER BY l.loan_date
             ROWS BETWEEN UNBOUNDED PRECEDING AND UNBOUNDED FOLLOWING) AS last_loan_in_branch
FROM loans l
JOIN book_copies c ON c.copy_id = l.copy_id
JOIN branches br ON br.branch_id = c.branch_id
ORDER BY branch, l.loan_date;

SELECT fine_id, amount,
       nth_value(amount, 2) OVER (ORDER BY amount DESC
             ROWS BETWEEN UNBOUNDED PRECEDING AND UNBOUNDED FOLLOWING) AS second_biggest
FROM fines
ORDER BY amount DESC;
