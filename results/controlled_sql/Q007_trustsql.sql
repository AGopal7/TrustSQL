SELECT COUNT(DISTINCT orders.order_id)
FROM orders
WHERE orders.order_status = 'delivered';
