SELECT sellers.seller_state 
FROM order_items
JOIN sellers ON order_items.seller_id = sellers.seller_id
GROUP BY sellers.seller_state
ORDER BY COUNT(order_items.order_item_id) DESC
LIMIT 1;
