SELECT COUNT(DISTINCT customer_unique_id) AS unique_customers_with_multiple_orders
FROM orders
GROUP BY customer_unique_id
HAVING COUNT(order_id) > 1;
