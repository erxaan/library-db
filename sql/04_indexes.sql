-- Создание индексов

CREATE INDEX IF NOT EXISTS idx_authors_last_first
    ON authors(last_name, first_name);

CREATE INDEX IF NOT EXISTS idx_books_title
    ON books(title);

CREATE INDEX IF NOT EXISTS idx_books_published_year
    ON books(published_year);

CREATE INDEX IF NOT EXISTS idx_book_authors_author_id
    ON book_authors(author_id);

CREATE INDEX IF NOT EXISTS idx_book_authors_book_id
    ON book_authors(book_id);

CREATE INDEX IF NOT EXISTS idx_loans_reader_date
    ON loans(reader_id, loan_date);

CREATE INDEX IF NOT EXISTS idx_loans_book
    ON loans(book_id);

CREATE INDEX IF NOT EXISTS idx_loans_not_returned
    ON loans(due_date)
    WHERE return_date IS NULL;
