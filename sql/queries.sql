SELECT c.customer_id, c.name, o.order_id, o.order_date, o.amount
FROM customers c
INNER JOIN orders o
ON c.customer_id = o.customer_id;

-- 2. Left join payments to include all orders, even if payment is missing
SELECT c.customer_id, c.name, o.order_id, o.order_date, o.amount, p.payment_type
FROM customers c
INNER JOIN orders o
ON c.customer_id = o.customer_id
LEFT JOIN payments p
ON o.order_id = p.order_id;

-- 3. Customer summary: total orders, total spent, average amount, last payment type
SELECT 
    c.name,
    COUNT(o.order_id) AS total_orders,
    SUM(o.amount) AS total_spent,
    AVG(o.amount) AS avg_order_amount,
    MAX(p.payment_type) AS last_payment_type
FROM customers c
INNER JOIN orders o
ON c.customer_id = o.customer_id
LEFT JOIN payments p
ON o.order_id = p.order_id
GROUP BY c.customer_id, c.name;