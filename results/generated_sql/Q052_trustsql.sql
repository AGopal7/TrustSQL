SELECT COUNT(DISTINCT customers.customer_unique_id) AS unique_customer_count
FROM customers
JOIN orders ON customers.customer_id = orders.customer_id
WHERE orders.order_status IN ('delivered', 'in progress');
