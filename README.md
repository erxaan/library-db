# База данных библиотеки

Реляционная БД для управления библиотекой на PostgreSQL.

## Файлы проекта

- `docs/db_schema.md` — схема БД (3НФ)
- `sql/01_schema.sql` — создание таблиц
- `sql/02_data.sql` — тестовые данные
- `sql/03_queries.sql` — примеры запросов (CRUD, NULL, UNION, CTE, оконные функции)
- `sql/04_indexes.sql` — индексы

## Установка

```bash
createdb library_db
psql -d library_db -f sql/01_schema.sql
psql -d library_db -f sql/02_data.sql
psql -d library_db -f sql/03_queries.sql
psql -d library_db -f sql/04_indexes.sql
```

