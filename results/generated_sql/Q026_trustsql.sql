SELECT COUNT(DISTINCT order_id)
FROM order_items
GROUP BY order_id
HAVING COUNT(*) > 1;
