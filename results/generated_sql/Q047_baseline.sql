SELECT c.customer_state, AVG(o.payment_value) AS average_order_value
FROM orders o
JOIN customers c ON o.customer_id = c.customer_id
GROUP BY c.customer_state
ORDER BY average_order_value DESC
LIMIT 1;
