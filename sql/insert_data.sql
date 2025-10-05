USE restaurant_db;

INSERT INTO customers (customer_id, name, email, join_date) VALUES
(101, 'John Doe', 'john@example.com', '2025-01-01'),
(102, 'Jane Smith', 'jane@example.com', '2025-02-15'),
(103, 'Alice Brown', 'alice@example.com', '2025-03-10'),
(104, 'Bob Martin', 'bob@example.com', '2025-04-20');

INSERT INTO orders (order_id, customer_id, order_date, amount) VALUES
(1, 101, '2025-09-01', 25.50),
(2, 102, '2025-09-01', 15.00),
(3, 101, '2025-09-02', 30.00),
(4, 103, '2025-09-03', 50.00),
(5, 103, '2025-09-04', 20.00);

INSERT INTO payments (payment_id, order_id, payment_type) VALUES
(1, 1, 'Credit Card'),
(2, 2, 'Cash'),
(3, 3, 'PayPal'),
(4, 4, 'Credit Card'),
(5, 5, 'Cash');
