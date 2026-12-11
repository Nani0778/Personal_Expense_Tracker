USE expense_tracker;

-- 1. Add a few example expenses (safe to run more than once only if you accept duplicates).
INSERT INTO expenses (expense_date, category_id, description, amount, payment_method)
VALUES
  ('2026-12-01', 1, 'Lunch', 120.00, 'UPI'),
  ('2026-12-02', 2, 'Bus fare', 80.00, 'Cash'),
  ('2026-12-03', 3, 'Notebook', 65.00, 'UPI'),
  ('2026-12-04', 4, 'Mobile recharge', 299.00, 'UPI'),
  ('2026-12-05', 1, 'Groceries', 350.00, 'Card');

-- 2. View all expenses with their category.
SELECT e.expense_id, e.expense_date, c.category_name,
       e.description, e.amount, e.payment_method
FROM expenses AS e
JOIN categories AS c ON e.category_id = c.category_id
ORDER BY e.expense_date DESC;

-- 3. Total spending by category.
SELECT c.category_name, SUM(e.amount) AS total_spent
FROM expenses AS e
JOIN categories AS c ON e.category_id = c.category_id
GROUP BY c.category_id, c.category_name
ORDER BY total_spent DESC;

-- 4. Monthly spending summary.
SELECT DATE_FORMAT(expense_date, '%Y-%m') AS spending_month,
       SUM(amount) AS monthly_total
FROM expenses
GROUP BY DATE_FORMAT(expense_date, '%Y-%m')
ORDER BY spending_month;

-- 5. Category-wise budget vs actual for December 2026.
SELECT c.category_name,
       b.budget_amount,
       COALESCE(SUM(e.amount), 0) AS actual_spent,
       b.budget_amount - COALESCE(SUM(e.amount), 0) AS remaining_budget
FROM monthly_budgets AS b
JOIN categories AS c ON c.category_id = b.category_id
LEFT JOIN expenses AS e
  ON e.category_id = b.category_id
 AND e.expense_date >= b.budget_month
 AND e.expense_date < DATE_ADD(b.budget_month, INTERVAL 1 MONTH)
WHERE b.budget_month = '2026-12-01'
GROUP BY c.category_id, c.category_name, b.budget_amount;

-- 6. Find expenses above the average expense amount.
SELECT expense_id, expense_date, description, amount
FROM expenses
WHERE amount > (SELECT AVG(amount) FROM expenses)
ORDER BY amount DESC;

-- 7. Insert / update a monthly budget.
INSERT INTO monthly_budgets (category_id, budget_month, budget_amount)
VALUES (1, '2026-12-01', 3000.00)
ON DUPLICATE KEY UPDATE budget_amount = VALUES(budget_amount);
