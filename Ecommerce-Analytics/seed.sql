INSERT INTO customers (name, email) VALUES
('Suman Sadhu', 'suman@example.com'),
('Riya Sen', 'riya@example.com'),
('Arjun Roy', 'arjun@example.com');

INSERT INTO products (name, category, price) VALUES
('Laptop', 'Electronics', 55000.00),
('Headphones', 'Electronics', 2500.00),
('Book', 'Stationery', 500.00);

INSERT INTO orders (customer_id, order_date) VALUES
(1, '2025-08-01'),
(2, '2025-08-05'),
(3, '2025-08-10');

INSERT INTO order_items (order_id, product_id, quantity) VALUES
(1, 1, 1),
(1, 2, 2),
(2, 3, 4),
(3, 1, 1),
(3, 3, 2);
