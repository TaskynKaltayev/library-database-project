INSERT INTO genres (name) VALUES
('Detective');

INSERT INTO authors (first_name, last_name, birth_year, country) VALUES
('Mukhtar', 'Auezov', 1897, 'Kazakhstan'),
('Fyodor', 'Dostoevsky', 1821, 'Russia'),
('Jane', 'Austen', 1775, 'United Kingdom'),
('Agatha', 'Christie', 1890, 'United Kingdom');

INSERT INTO books (title, isbn, publisher_id, genre_id, publication_year, language) VALUES
('The Path of Abai', '978-601-7046-11-2', 3, 1, 1942, 'Kazakh'),
('Crime and Punishment', '978-5-04-116633-1', 3, 1, 1866, 'Russian'),
('Pride and Prejudice', '978-0-14-143951-8', 1, 1, 1813, 'English'),
('Murder on the Orient Express', '978-0-06-269366-2', 2, 5, 1934, 'English'),
('I, Robot', '978-0-553-29438-8', 2, 2, 1950, 'English'),
('Animal Farm', '978-0-452-28424-1', 1, 1, 1945, 'English');

INSERT INTO book_authors (book_id, author_id) VALUES
(5, 5),
(6, 6),
(7, 7),
(8, 8),
(9, 2),
(10, 1);

INSERT INTO book_copies (book_id, branch_id, status) VALUES
(5, 1, 'available'),
(5, 3, 'loaned'),
(6, 1, 'loaned'),
(6, 2, 'available'),
(7, 3, 'available'),
(8, 1, 'loaned'),
(8, 2, 'available'),
(9, 3, 'repair'),
(10, 1, 'available'),
(10, 2, 'lost');

INSERT INTO members (first_name, last_name, email, phone, address, registration_date) VALUES
('Aliya', 'Nurlanova', 'aliya.n@mail.com', '+7-707-111-2201', '15 Satpayev St, Almaty', '2025-04-02'),
('Bauyrzhan', 'Omarov', 'b.omarov@mail.com', '+7-707-111-2202', '22 Tole Bi St, Almaty', '2025-05-11'),
('Kamila', 'Akhmetova', 'kamila.a@mail.com', '+7-707-111-2203', '7 Furmanov St, Almaty', '2025-06-19'),
('Yerlan', 'Bekturov', 'yerlan.b@mail.com', '+7-707-111-2204', '31 Gogol St, Almaty', '2025-08-03'),
('Anna', 'Kim', 'anna.kim@mail.com', '+7-707-111-2205', '9 Rozybakiev St, Almaty', '2025-09-27'),
('Nursultan', 'Zhaksybekov', 'nursultan.z@mail.com', '+7-707-111-2206', '40 Abay Ave, Almaty', '2025-11-14'),
('Gulnara', 'Ismailova', 'gulnara.i@mail.com', '+7-707-111-2207', '3 Zheltoksan St, Almaty', '2026-01-20');

INSERT INTO loans (copy_id, member_id, staff_id, loan_date, due_date, return_date) VALUES
(3, 4, 1, '2026-04-03', '2026-04-17', '2026-04-15'),
(4, 5, 3, '2026-04-10', '2026-04-24', '2026-04-30'),
(6, 1, 1, '2026-04-22', '2026-05-06', '2026-05-05'),
(9, 6, 2, '2026-05-02', '2026-05-16', '2026-05-14'),
(10, 4, 3, '2026-05-12', '2026-05-26', '2026-06-04'),
(12, 8, 2, '2026-05-20', '2026-06-03', '2026-06-02'),
(14, 9, 1, '2026-06-05', '2026-06-19', '2026-06-18'),
(9, 4, 2, '2026-06-14', '2026-06-28', '2026-07-10'),
(13, 6, 3, '2026-06-25', '2026-07-09', '2026-07-08'),
(4, 4, 3, '2026-07-08', '2026-07-22', '2026-07-21'),
(3, 5, 1, '2026-07-15', '2026-07-29', '2026-08-05'),
(15, 7, 2, '2026-07-20', '2026-08-03', NULL),
(6, 8, 1, '2026-08-04', '2026-08-18', '2026-08-17'),
(7, 9, 3, '2026-08-20', '2026-09-03', NULL),
(8, 10, 1, '2026-09-01', '2026-09-15', NULL),
(11, 1, 1, '2026-09-10', '2026-09-24', NULL);

INSERT INTO reservations (book_id, member_id, reservation_date, status) VALUES
(8, 5, '2026-08-25', 'pending'),
(6, 7, '2026-09-02', 'pending'),
(1, 9, '2026-07-01', 'fulfilled'),
(10, 4, '2026-06-10', 'cancelled'),
(5, 10, '2026-09-12', 'pending');

INSERT INTO fines (loan_id, amount, paid, issue_date) VALUES
(6, 300.00, TRUE, '2026-05-01'),
(9, 450.00, TRUE, '2026-06-05'),
(12, 600.00, FALSE, '2026-07-11'),
(15, 350.00, TRUE, '2026-08-06'),
(16, 5000.00, FALSE, '2026-08-20'),
(18, 1000.00, FALSE, '2026-09-24');

SELECT l.loan_id, m.first_name || ' ' || m.last_name AS member, b.title,
       l.loan_date, l.due_date, l.return_date
FROM loans l
JOIN members m ON m.member_id = l.member_id
JOIN book_copies c ON c.copy_id = l.copy_id
JOIN books b ON b.book_id = c.book_id
WHERE l.loan_date BETWEEN '2026-06-01' AND '2026-09-30'
  AND (l.return_date > l.due_date OR l.return_date IS NULL)
ORDER BY l.loan_date;

COPY (
    SELECT l.loan_id, m.first_name || ' ' || m.last_name AS member, b.title,
           l.loan_date, l.due_date, l.return_date
    FROM loans l
    JOIN members m ON m.member_id = l.member_id
    JOIN book_copies c ON c.copy_id = l.copy_id
    JOIN books b ON b.book_id = c.book_id
    WHERE l.loan_date BETWEEN '2026-06-01' AND '2026-09-30'
      AND (l.return_date > l.due_date OR l.return_date IS NULL)
    ORDER BY l.loan_date
) TO 'C:\data\library\overdue_loans.csv' WITH (FORMAT csv, HEADER);

SELECT b.title, a.last_name AS author, g.name AS genre, count(l.loan_id) AS times_loaned
FROM books b
JOIN book_authors ba ON ba.book_id = b.book_id
JOIN authors a ON a.author_id = ba.author_id
JOIN genres g ON g.genre_id = b.genre_id
LEFT JOIN book_copies c ON c.book_id = b.book_id
LEFT JOIN loans l ON l.copy_id = c.copy_id
WHERE b.language IN ('English', 'Russian')
GROUP BY b.title, a.last_name, g.name
ORDER BY times_loaned DESC, b.title;

COPY (
    SELECT b.title, a.last_name AS author, g.name AS genre, count(l.loan_id) AS times_loaned
    FROM books b
    JOIN book_authors ba ON ba.book_id = b.book_id
    JOIN authors a ON a.author_id = ba.author_id
    JOIN genres g ON g.genre_id = b.genre_id
    LEFT JOIN book_copies c ON c.book_id = b.book_id
    LEFT JOIN loans l ON l.copy_id = c.copy_id
    WHERE b.language IN ('English', 'Russian')
    GROUP BY b.title, a.last_name, g.name
    ORDER BY times_loaned DESC, b.title
) TO 'C:\data\library\popular_books.csv' WITH (FORMAT csv, HEADER);
