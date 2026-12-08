SELECT count(DISTINCT order_id) 
FROM order_items 
GROUP BY order_id 
HAVING count(order_item_id) > 1
