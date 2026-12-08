SELECT customer_state, COUNT(*) AS order_count
FROM orders
GROUP BY customer_state
ORDER BY order_count DESC
LIMIT 1;
