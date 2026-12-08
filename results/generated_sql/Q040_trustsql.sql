SELECT COUNT(DISTINCT customer_id) AS unique_customers_with_multiple_orders
FROM (
    SELECT customer_id
    FROM orders
    GROUP BY customer_id
    HAVING COUNT(order_id) > 1
) AS multiple_orders;
