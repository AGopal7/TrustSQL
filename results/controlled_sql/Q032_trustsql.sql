SELECT COUNT(DISTINCT order_id)
FROM orders
WHERE YEAR(order_purchase_timestamp) = 2018;
