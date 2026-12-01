GRANT SELECT ON publishers, genres, authors, books, book_authors, branches, book_copies TO readers;
GRANT SELECT, UPDATE ON members TO readers;
GRANT SELECT ON loans, fines TO readers;
GRANT SELECT, INSERT, UPDATE, DELETE ON reservations TO readers;
GRANT USAGE ON SEQUENCE reservations_reservation_id_seq TO readers;

GRANT SELECT, INSERT, UPDATE, DELETE
    ON publishers, genres, authors, books, book_authors, branches,
       book_copies, members, loans, reservations, fines
    TO librarians;
GRANT SELECT ON staff TO librarians;
GRANT USAGE ON ALL SEQUENCES IN SCHEMA public TO librarians;

ALTER TABLE members ENABLE ROW LEVEL SECURITY;
ALTER TABLE loans ENABLE ROW LEVEL SECURITY;
ALTER TABLE reservations ENABLE ROW LEVEL SECURITY;
ALTER TABLE fines ENABLE ROW LEVEL SECURITY;

CREATE POLICY reader_members ON members TO readers
    USING (lower(first_name) = current_user);
CREATE POLICY reader_loans ON loans TO readers
    USING (member_id IN (SELECT member_id FROM members));
CREATE POLICY reader_reservations ON reservations TO readers
    USING (member_id IN (SELECT member_id FROM members));
CREATE POLICY reader_fines ON fines TO readers
    USING (loan_id IN (SELECT loan_id FROM loans));

CREATE POLICY librarian_members ON members TO librarians USING (true);
CREATE POLICY librarian_loans ON loans TO librarians USING (true);
CREATE POLICY librarian_reservations ON reservations TO librarians USING (true);
CREATE POLICY librarian_fines ON fines TO librarians USING (true);

SET ROLE alibek;
SELECT title, publication_year, language FROM books;

SET ROLE alibek;
SELECT member_id, first_name, last_name, email FROM members;

SET ROLE alibek;
SELECT loan_id, copy_id, loan_date, due_date, return_date FROM loans;

SET ROLE alibek;
SELECT * FROM fines;

SET ROLE alibek;
INSERT INTO reservations (book_id, member_id) VALUES (7, 1);

SET ROLE alibek;
INSERT INTO reservations (book_id, member_id) VALUES (7, 2);

SET ROLE alibek;
INSERT INTO books (title) VALUES ('Test book');

SET ROLE alibek;
SELECT * FROM staff;

SET ROLE madina;
SELECT loan_id, member_id, loan_date, return_date FROM loans;

SET ROLE aigerim;
SELECT count(*) AS all_members FROM members;

SET ROLE aigerim;
SELECT first_name, last_name, position FROM staff;

SET ROLE aigerim;
UPDATE staff SET phone = '+7-701-000-0000' WHERE staff_id = 1;

SET ROLE aigerim;
INSERT INTO loans (copy_id, member_id, staff_id, due_date)
VALUES (14, 3, 1, CURRENT_DATE + 14);

RESET ROLE;
SELECT current_user;
