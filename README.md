# Personal Expense Tracker – SQL Database

A MySQL database project for recording expenses, organizing them by category, setting monthly budgets, and producing spending summaries.

## Database concepts demonstrated
- Database and table creation
- Primary keys, foreign keys, unique constraints, and check constraints
- INSERT, SELECT, UPDATE-style upsert, and filtering
- INNER JOIN and LEFT JOIN
- GROUP BY, aggregate functions, and subqueries
- Monthly budget versus actual spending

## Run using MySQL Workbench
1. Open MySQL Workbench and connect to your local MySQL server.
2. Open `schema.sql` and execute it first.
3. Open `queries.sql` and execute the statements in order.
4. Review the result grids for each SELECT query.

## Project structure
- `schema.sql` – creates the database, tables, relationships, and categories.
- `queries.sql` – sample records and reporting queries.

## Before publishing
Run both SQL files on your own MySQL installation. Check the output, add a few expenses of your own, and be ready to explain the joins, grouping, and foreign keys. The sample rows are demonstration data.
