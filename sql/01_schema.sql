-- Создание таблиц БД библиотеки

DROP TABLE IF EXISTS loans        CASCADE;
DROP TABLE IF EXISTS book_authors CASCADE;
DROP TABLE IF EXISTS books        CASCADE;
DROP TABLE IF EXISTS readers      CASCADE;
DROP TABLE IF EXISTS authors      CASCADE;

CREATE TABLE authors (
    author_id   SERIAL PRIMARY KEY,
    first_name  TEXT        NOT NULL,
    last_name   TEXT        NOT NULL,
    birth_date  DATE,
    country     TEXT
);

CREATE TABLE readers (
    reader_id     SERIAL PRIMARY KEY,
    full_name     TEXT        NOT NULL,
    email         TEXT        UNIQUE,
    phone         TEXT,
    address       TEXT,
    registered_at DATE        NOT NULL DEFAULT CURRENT_DATE,
    is_active     BOOLEAN     NOT NULL DEFAULT TRUE
);

CREATE TABLE books (
    book_id        SERIAL PRIMARY KEY,
    title          TEXT        NOT NULL,
    isbn           VARCHAR(20) UNIQUE,
    published_year INTEGER,
    pages          INTEGER,
    language_code  VARCHAR(5),
    CONSTRAINT chk_book_pages CHECK (pages IS NULL OR pages > 0)
);

CREATE TABLE book_authors (
    book_id   INTEGER NOT NULL REFERENCES books(book_id)     ON DELETE CASCADE,
    author_id INTEGER NOT NULL REFERENCES authors(author_id) ON DELETE CASCADE,
    PRIMARY KEY (book_id, author_id)
);

CREATE TABLE loans (
    loan_id     SERIAL PRIMARY KEY,
    book_id     INTEGER NOT NULL REFERENCES books(book_id)      ON DELETE RESTRICT,
    reader_id   INTEGER NOT NULL REFERENCES readers(reader_id)  ON DELETE RESTRICT,
    loan_date   DATE    NOT NULL DEFAULT CURRENT_DATE,
    due_date    DATE    NOT NULL,
    return_date DATE,
    CONSTRAINT chk_due_after_loan
        CHECK (due_date >= loan_date),
    CONSTRAINT chk_return_after_loan
        CHECK (return_date IS NULL OR return_date >= loan_date)
);
