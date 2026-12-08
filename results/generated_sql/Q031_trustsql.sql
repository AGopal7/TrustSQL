SELECT COUNT(DISTINCT order_id)
FROM orders
WHERE order_purchase_timestamp >= '2017-01-01 00:00:00'
  AND order_purchase_timestamp < '2018-01-01 00:00:00';
