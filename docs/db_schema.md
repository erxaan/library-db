# Схема базы данных библиотеки

## Таблицы

### Authors
- `author_id` — первичный ключ (SERIAL)
- `first_name` — имя (NOT NULL)
- `last_name` — фамилия (NOT NULL)
- `birth_date` — дата рождения
- `country` — страна

### Books
- `book_id` — первичный ключ (SERIAL)
- `title` — название (NOT NULL)
- `isbn` — ISBN (UNIQUE)
- `published_year` — год издания
- `pages` — количество страниц (CHECK: > 0)
- `language_code` — код языка

### Readers
- `reader_id` — первичный ключ (SERIAL)
- `full_name` — ФИО (NOT NULL)
- `email` — email (UNIQUE)
- `phone` — телефон
- `address` — адрес
- `registered_at` — дата регистрации (DEFAULT CURRENT_DATE)
- `is_active` — активный читатель (DEFAULT TRUE)

### Loans
- `loan_id` — первичный ключ (SERIAL)
- `book_id` — FK на Books
- `reader_id` — FK на Readers
- `loan_date` — дата выдачи (DEFAULT CURRENT_DATE)
- `due_date` — срок возврата
- `return_date` — дата возврата

### Book_Authors
- `book_id` — FK на Books
- `author_id` — FK на Authors
- Составной первичный ключ (book_id, author_id)

## Связи

- Книга ↔ Автор: многие-ко-многим (через Book_Authors)
- Книга → Заказ: один-ко-многим
- Читатель → Заказ: один-ко-многим

## Нормализация

Схема в третьей нормальной форме (3НФ):
- Каждая таблица имеет первичный ключ
- Нет частичных зависимостей
- Нет транзитивных зависимостей