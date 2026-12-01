COPY (
    SELECT json_agg(row_to_json(b) ORDER BY b.book_id)
    FROM books b
) TO 'C:\data\library\books.json';

COPY (
    SELECT json_agg(json_build_object(
        'member_id', member_id,
        'name', first_name || ' ' || last_name,
        'email', email,
        'registered', registration_date
    ) ORDER BY member_id)
    FROM members
) TO 'C:\data\library\members.json';
