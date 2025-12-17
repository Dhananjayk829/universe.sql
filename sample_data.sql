
-- Sample data for sample_shop
INSERT INTO customers (name, email) VALUES
('Amit Shah', 'amit@example.com'),
('Riya Patel', 'riya@example.com'),
('Vikram Desai', 'vikram@example.com');

INSERT INTO products (name, category, price) VALUES
('Lenovo ThinkPad E14', 'Laptops', 65000.00),
('HP Pavilion 15', 'Laptops', 72000.00),
('Logitech M235 Mouse', 'Accessories', 999.00),
('Dell 24" Monitor', 'Accessories', 14500.00);

-- Orders
INSERT INTO orders (customer_id, order_date) VALUES
(1, '2025-11-15'),
(2, '2025-11-20');

-- Order items
INSERT INTO order_items (order_id, product_id, quantity, unit_price) VALUES
(1, 1, 1, 65000.00),
(1, 3, 2, 999.00),
(2, 2, 1, 72000.00),
(2, 4, 1, 14500.00);

-- Employees (self-referencing)
INSERT INTO employees (name, manager_id) VALUES
('Taukil Shaikh', NULL),
('Dhananjay Kumar', 1),
('Akash Mehta', 1);

-- User profiles (1-1)
INSERT INTO user_profiles (customer_id, phone, address) VALUES
(1, '+91-98XXXXXX01', 'Surat, Gujarat'),
(2, '+91-98XXXXXX02', 'Surat, Gujarat');
