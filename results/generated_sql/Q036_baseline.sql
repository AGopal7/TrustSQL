SELECT EXTRACT(MONTH FROM o.order_purchase_timestamp) AS month, SUM(i.price) AS revenue
FROM orders o
JOIN order_items i ON o.order_id = i.order_id
GROUP BY month
ORDER BY revenue DESC
LIMIT 1;
