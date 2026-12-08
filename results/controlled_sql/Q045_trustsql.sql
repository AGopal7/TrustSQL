SELECT COUNT(DISTINCT orders.order_id)
FROM orders
WHERE orders.order_status = 'delivered'
  AND orders.order_delivered_customer_date > orders.order_estimated_delivery_date;
