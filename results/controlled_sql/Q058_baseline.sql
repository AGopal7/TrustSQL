SELECT sellers.seller_state
FROM order_items
JOIN sellers ON order_items.seller_id = sellers.seller_id
GROUP BY sellers.seller_state
ORDER BY SUM(order_items.price) DESC
LIMIT 1;
