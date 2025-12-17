
-- Basic SELECT
SELECT * FROM products;

-- Filter by category
SELECT name, price FROM products WHERE category = 'Laptops';

-- INSERT example
INSERT INTO products (name, category, price) VALUES ('Apple MacBook Air', 'Laptops', 99999.00);

-- UPDATE example
UPDATE products SET price = price * 0.95 WHERE category = 'Accessories'; -- 5% discount

-- DELETE example
DELETE FROM products WHERE name = 'Logitech M235 Mouse';

-- INNER JOIN: customers with orders
SELECT c.name AS customer, o.id AS order_id, o.order_date
FROM customers c
INNER JOIN orders o ON o.customer_id = c.id;

-- LEFT JOIN: all customers with any orders (customers without orders included)
SELECT c.name AS customer, o.id AS order_id, o.order_date
FROM customers c
LEFT JOIN orders o ON o.customer_id = c.id
ORDER BY c.name;

-- FULL JOIN: combine left & right unmatched
SELECT c.name AS customer, o.id AS order_id
FROM customers c
FULL JOIN orders o ON o.customer_id = c.id;

-- Many-to-Many via junction table
SELECT o.id AS order_id, p.name AS product, oi.quantity, oi.unit_price
FROM orders o
JOIN order_items oi ON oi.order_id = o.id
JOIN products p ON p.id = oi.product_id
ORDER BY o.id;

-- Self JOIN: employees and their managers
SELECT e.name AS employee, m.name AS manager
FROM employees e
LEFT JOIN employees m ON e.manager_id = m.id
ORDER BY manager NULLS FIRST, employee;

-- Aggregation: total order value per order
SELECT o.id AS order_id,
       SUM(oi.quantity * oi.unit_price) AS order_total
FROM orders o
JOIN order_items oi ON oi.order_id = o.id
GROUP BY o.id
ORDER BY o.id;

-- Constraint checks
-- Try inserting invalid price (should fail due to CHECK)
-- INSERT INTO products (name, category, price) VALUES ('Bad Product', 'Laptops', -10);

-- Unique email constraint test (should fail)
-- INSERT INTO customers (name, email) VALUES ('Duplicate Email', 'amit@example.com');
