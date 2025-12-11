-- Примеры запросов

-- CRUD: Create
INSERT INTO books (title, isbn, published_year, pages, language_code) 
VALUES ('Руслан и Людмила', '9785171234580', 1820, 256, 'ru');

INSERT INTO book_authors (book_id, author_id)
SELECT 
    (SELECT MAX(book_id) FROM books WHERE title = 'Руслан и Людмила'),
    (SELECT author_id FROM authors WHERE last_name = 'Пушкин' AND first_name = 'Александр');

-- CRUD: Read
SELECT
    b.book_id,
    b.title,
    b.published_year,
    b.language_code,
    STRING_AGG(
        a.last_name || ' ' || a.first_name,
        ', ' ORDER BY a.last_name, a.first_name
    ) AS authors
FROM books b
JOIN book_authors ba ON ba.book_id  = b.book_id
JOIN authors      a  ON a.author_id = ba.author_id
GROUP BY b.book_id, b.title, b.published_year, b.language_code
ORDER BY b.book_id;

-- CRUD: Update
UPDATE readers
SET email = 'ivanov.new@example.com'
WHERE reader_id = 1;

-- CRUD: Delete
DELETE FROM loans
WHERE book_id = 4;

DELETE FROM books
WHERE book_id = 4;

-- Работа с NULL
SELECT
    l.loan_id,
    r.full_name AS reader,
    b.title     AS book,
    l.loan_date,
    l.due_date,
    COALESCE(
        TO_CHAR(l.return_date, 'YYYY-MM-DD'),
        'не возвращена'
    ) AS return_date_display
FROM loans   l
JOIN readers r ON r.reader_id = l.reader_id
JOIN books   b ON b.book_id   = l.book_id
ORDER BY l.loan_id;

-- UNION vs UNION ALL
SELECT full_name AS person_name, 'reader' AS role
FROM readers

UNION

SELECT a.last_name || ' ' || a.first_name AS person_name, 'author' AS role
FROM authors;

-- UNION ALL
SELECT full_name AS person_name, 'reader' AS role
FROM readers

UNION ALL

SELECT a.last_name || ' ' || a.first_name AS person_name, 'author' AS role
FROM authors;

-- Рекурсивный CTE
WITH RECURSIVE author_book_tree AS (
    SELECT
        a.author_id,
        NULL::INTEGER AS book_id,
        a.last_name || ' ' || a.first_name AS node_name,
        0 AS level
    FROM authors a

    UNION ALL
    SELECT
        abt.author_id,
        b.book_id,
        '  ' || b.title AS node_name,
        abt.level + 1   AS level
    FROM author_book_tree abt
    JOIN book_authors ba ON ba.author_id = abt.author_id
    JOIN books        b  ON b.book_id    = ba.book_id
    WHERE abt.level = 0
)
SELECT
    author_id,
    book_id,
    level,
    node_name
FROM author_book_tree
ORDER BY author_id, level, book_id;

-- Оконные функции: ROW_NUMBER
SELECT
    l.loan_id,
    l.reader_id,
    r.full_name,
    l.book_id,
    b.title,
    l.loan_date,
    ROW_NUMBER() OVER (
        PARTITION BY l.reader_id
        ORDER BY l.loan_date
    ) AS loan_number_for_reader
FROM loans   l
JOIN readers r ON r.reader_id = l.reader_id
JOIN books   b ON b.book_id   = l.book_id
ORDER BY r.full_name, l.loan_date;

-- Оконные функции: RANK
SELECT
    t.reader_id,
    t.full_name,
    t.total_loans,
    RANK() OVER (ORDER BY t.total_loans DESC) AS activity_rank
FROM (
    SELECT
        r.reader_id,
        r.full_name,
        COUNT(*) AS total_loans
    FROM loans   l
    JOIN readers r ON r.reader_id = l.reader_id
    GROUP BY r.reader_id, r.full_name
) AS t
ORDER BY activity_rank;
