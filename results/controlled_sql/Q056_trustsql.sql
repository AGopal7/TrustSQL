SELECT COUNT(DISTINCT orders.order_id) AS delivered_order_count
FROM orders
WHERE orders.order_status = 'delivered';
