SELECT fine_id, loan_id, amount,
       round(avg(amount) OVER (), 2) AS avg_fine,
       sum(amount) OVER () AS total_fines
FROM fines
ORDER BY fine_id;

SELECT c.copy_id, b.title, br.name AS branch, c.status,
       count(*) OVER (PARTITION BY c.branch_id) AS copies_in_branch
FROM book_copies c
JOIN books b ON b.book_id = c.book_id
JOIN branches br ON br.branch_id = c.branch_id
ORDER BY br.name, c.copy_id;

SELECT m.first_name || ' ' || m.last_name AS member, f.fine_id, f.amount,
       sum(f.amount) OVER (PARTITION BY m.member_id) AS member_total
FROM fines f
JOIN loans l ON l.loan_id = f.loan_id
JOIN members m ON m.member_id = l.member_id
ORDER BY member_total DESC, member;

SELECT fine_id, issue_date, amount,
       sum(amount) OVER (ORDER BY issue_date) AS running_total
FROM fines
ORDER BY issue_date;

SELECT m.first_name || ' ' || m.last_name AS member, l.loan_id, l.loan_date,
       row_number() OVER (PARTITION BY l.member_id ORDER BY l.loan_date) AS loan_number
FROM loans l
JOIN members m ON m.member_id = l.member_id
ORDER BY member, l.loan_date;

SELECT b.title, count(l.loan_id) AS times_loaned,
       rank() OVER (ORDER BY count(l.loan_id) DESC) AS rnk,
       dense_rank() OVER (ORDER BY count(l.loan_id) DESC) AS dense_rnk
FROM books b
LEFT JOIN book_copies c ON c.book_id = b.book_id
LEFT JOIN loans l ON l.copy_id = c.copy_id
GROUP BY b.title;

SELECT m.first_name || ' ' || m.last_name AS member, count(l.loan_id) AS loans,
       ntile(3) OVER (ORDER BY count(l.loan_id) DESC) AS activity_group
FROM members m
LEFT JOIN loans l ON l.member_id = m.member_id
GROUP BY m.member_id, m.first_name, m.last_name;
