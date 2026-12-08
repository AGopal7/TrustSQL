SELECT AVG(price) AS average_merchandise_value
FROM order_items
JOIN orders ON order_items.order_id = orders.order_id
WHERE orders.order_status = 'delivered'
