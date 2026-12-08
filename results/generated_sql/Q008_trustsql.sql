SELECT COUNT(*) AS canceled_orders_count
FROM orders
WHERE order_status = 'canceled';
