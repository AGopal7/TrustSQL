SELECT seller_state, SUM(price) AS total_sales
FROM order_items
JOIN sellers ON order_items.seller_id = sellers.seller_id
GROUP BY seller_state
ORDER BY total_sales DESC
LIMIT 1;
