-- ==========================================================
-- Library Database — PostgreSQL DDL + sample data
-- ==========================================================

-- 1. PUBLISHERS
CREATE TABLE publishers (
    publisher_id SERIAL PRIMARY KEY,
    name         VARCHAR(150) NOT NULL,
    address      VARCHAR(200),
    phone        VARCHAR(20)
);

-- 2. GENRES
CREATE TABLE genres (
    genre_id SERIAL PRIMARY KEY,
    name     VARCHAR(80) NOT NULL UNIQUE
);

-- 3. AUTHORS
CREATE TABLE authors (
    author_id  SERIAL PRIMARY KEY,
    first_name VARCHAR(80) NOT NULL,
    last_name  VARCHAR(80) NOT NULL,
    birth_year INT,
    country    VARCHAR(80)
);

-- 4. BOOKS
CREATE TABLE books (
    book_id           SERIAL PRIMARY KEY,
    title             VARCHAR(250) NOT NULL,
    isbn              VARCHAR(20) UNIQUE,
    publisher_id      INT REFERENCES publishers(publisher_id),
    genre_id          INT REFERENCES genres(genre_id),
    publication_year  INT,
    language          VARCHAR(40)
);

-- 5. BOOK_AUTHORS (resolves M:N between books and authors)
CREATE TABLE book_authors (
    book_id   INT REFERENCES books(book_id),
    author_id INT REFERENCES authors(author_id),
    PRIMARY KEY (book_id, author_id)
);

-- 6. BRANCHES
CREATE TABLE branches (
    branch_id SERIAL PRIMARY KEY,
    name      VARCHAR(120) NOT NULL,
    address   VARCHAR(200),
    phone     VARCHAR(20)
);

-- 7. BOOK_COPIES
CREATE TABLE book_copies (
    copy_id   SERIAL PRIMARY KEY,
    book_id   INT REFERENCES books(book_id),
    branch_id INT REFERENCES branches(branch_id),
    status    VARCHAR(20) NOT NULL DEFAULT 'available'
        CHECK (status IN ('available', 'loaned', 'lost', 'repair'))
);

-- 8. STAFF
CREATE TABLE staff (
    staff_id   SERIAL PRIMARY KEY,
    first_name VARCHAR(80) NOT NULL,
    last_name  VARCHAR(80) NOT NULL,
    position   VARCHAR(60),
    branch_id  INT REFERENCES branches(branch_id),
    email      VARCHAR(120) UNIQUE,
    phone      VARCHAR(20)
);

-- 9. MEMBERS
CREATE TABLE members (
    member_id          SERIAL PRIMARY KEY,
    first_name         VARCHAR(80) NOT NULL,
    last_name          VARCHAR(80) NOT NULL,
    email              VARCHAR(120) UNIQUE NOT NULL,
    phone              VARCHAR(20),
    address            VARCHAR(200),
    registration_date  DATE NOT NULL DEFAULT CURRENT_DATE
);

-- 10. LOANS
CREATE TABLE loans (
    loan_id     SERIAL PRIMARY KEY,
    copy_id     INT REFERENCES book_copies(copy_id),
    member_id   INT REFERENCES members(member_id),
    staff_id    INT REFERENCES staff(staff_id),
    loan_date   DATE NOT NULL DEFAULT CURRENT_DATE,
    due_date    DATE NOT NULL,
    return_date DATE
);

-- 11. RESERVATIONS
CREATE TABLE reservations (
    reservation_id    SERIAL PRIMARY KEY,
    book_id           INT REFERENCES books(book_id),
    member_id         INT REFERENCES members(member_id),
    reservation_date  DATE NOT NULL DEFAULT CURRENT_DATE,
    status            VARCHAR(20) NOT NULL DEFAULT 'pending'
        CHECK (status IN ('pending', 'fulfilled', 'cancelled'))
);

-- 12. FINES
CREATE TABLE fines (
    fine_id    SERIAL PRIMARY KEY,
    loan_id    INT REFERENCES loans(loan_id),
    amount     NUMERIC(8,2) NOT NULL,
    paid       BOOLEAN NOT NULL DEFAULT FALSE,
    issue_date DATE NOT NULL DEFAULT CURRENT_DATE
);

-- ==========================================================
-- INSERT statements (>= 3 rows per table)
-- ==========================================================

INSERT INTO publishers (name, address, phone) VALUES
('Penguin Random House', '1745 Broadway, New York, USA', '+1-212-555-0100'),
('HarperCollins', '195 Broadway, New York, USA', '+1-212-555-0133'),
('Eksmo', '20 Zorge St, Moscow, Russia', '+7-495-411-6800');

INSERT INTO genres (name) VALUES
('Fiction'),
('Science Fiction'),
('History'),
('Fantasy');

INSERT INTO authors (first_name, last_name, birth_year, country) VALUES
('George', 'Orwell', 1903, 'United Kingdom'),
('Isaac', 'Asimov', 1920, 'USA'),
('Abai', 'Kunanbaev', 1845, 'Kazakhstan'),
('J.R.R.', 'Tolkien', 1892, 'United Kingdom');

INSERT INTO books (title, isbn, publisher_id, genre_id, publication_year, language) VALUES
('1984', '978-0-452-28423-4', 1, 1, 1949, 'English'),
('Foundation', '978-0-553-29335-0', 2, 2, 1951, 'English'),
('The Hobbit', '978-0-618-00221-4', 1, 4, 1937, 'English'),
('Book of Words', '978-5-04-091234-5', 3, 3, 1890, 'Kazakh');

INSERT INTO book_authors (book_id, author_id) VALUES
(1, 1),
(2, 2),
(3, 4),
(4, 3);

INSERT INTO branches (name, address, phone) VALUES
('Central Library', '12 Abay Ave, Almaty', '+7-727-555-0101'),
('North Branch', '45 Dostyk Ave, Almaty', '+7-727-555-0102'),
('University Branch', '5 Al-Farabi Ave, Almaty', '+7-727-555-0103');

INSERT INTO book_copies (book_id, branch_id, status) VALUES
(1, 1, 'available'),
(1, 2, 'loaned'),
(2, 1, 'available'),
(3, 3, 'available'),
(4, 2, 'loaned');

INSERT INTO staff (first_name, last_name, position, branch_id, email, phone) VALUES
('Aigerim', 'Bekova', 'Librarian', 1, 'a.bekova@library.kz', '+7-701-111-2233'),
('Daniyar', 'Serikov', 'Branch Manager', 2, 'd.serikov@library.kz', '+7-701-222-3344'),
('Elena', 'Petrova', 'Librarian', 3, 'e.petrova@library.kz', '+7-701-333-4455');

INSERT INTO members (first_name, last_name, email, phone, address, registration_date) VALUES
('Alibek', 'Sagyndykov', 'alibek.s@mail.com', '+7-707-444-5566', '10 Zhandosov St, Almaty', '2025-01-15'),
('Madina', 'Tulegenova', 'madina.t@mail.com', '+7-707-555-6677', '8 Seifullin Ave, Almaty', '2025-02-20'),
('John', 'Smith', 'john.smith@mail.com', '+7-707-666-7788', '3 Kabanbay Batyr St, Almaty', '2025-03-05');

INSERT INTO loans (copy_id, member_id, staff_id, loan_date, due_date, return_date) VALUES
(2, 1, 1, '2026-08-01', '2026-08-15', NULL),
(5, 2, 2, '2026-08-10', '2026-08-24', NULL),
(1, 3, 1, '2026-07-01', '2026-07-15', '2026-07-14'),
(3, 2, 3, '2026-06-01', '2026-06-15', '2026-06-20');

INSERT INTO reservations (book_id, member_id, reservation_date, status) VALUES
(2, 3, '2026-08-20', 'pending'),
(4, 1, '2026-08-18', 'fulfilled'),
(3, 2, '2026-08-25', 'pending');

INSERT INTO fines (loan_id, amount, paid, issue_date) VALUES
(1, 500.00, FALSE, '2026-08-16'),
(2, 300.00, FALSE, '2026-08-25'),
(4, 250.00, TRUE, '2026-06-21');
