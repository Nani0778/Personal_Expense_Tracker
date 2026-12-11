-- Personal Expense Tracker: MySQL database structure
CREATE DATABASE IF NOT EXISTS expense_tracker;
USE expense_tracker;

CREATE TABLE IF NOT EXISTS categories (
    category_id INT AUTO_INCREMENT PRIMARY KEY,
    category_name VARCHAR(50) NOT NULL UNIQUE
);

CREATE TABLE IF NOT EXISTS expenses (
    expense_id INT AUTO_INCREMENT PRIMARY KEY,
    expense_date DATE NOT NULL,
    category_id INT NOT NULL,
    description VARCHAR(150),
    amount DECIMAL(10,2) NOT NULL,
    payment_method VARCHAR(30),
    CONSTRAINT chk_expense_amount CHECK (amount > 0),
    CONSTRAINT fk_expense_category
        FOREIGN KEY (category_id) REFERENCES categories(category_id)
);

CREATE TABLE IF NOT EXISTS monthly_budgets (
    budget_id INT AUTO_INCREMENT PRIMARY KEY,
    category_id INT NOT NULL,
    budget_month DATE NOT NULL,
    budget_amount DECIMAL(10,2) NOT NULL,
    CONSTRAINT chk_budget_amount CHECK (budget_amount >= 0),
    CONSTRAINT fk_budget_category
        FOREIGN KEY (category_id) REFERENCES categories(category_id),
    CONSTRAINT uq_category_month UNIQUE (category_id, budget_month)
);

INSERT IGNORE INTO categories (category_name) VALUES
    ('Food'), ('Travel'), ('Education'), ('Bills'), ('Shopping');
