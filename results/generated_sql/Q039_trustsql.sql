SELECT COUNT(DISTINCT customers.customer_unique_id) AS unique_customer_count
FROM orders
JOIN customers ON orders.customer_id = customers.customer_id;
