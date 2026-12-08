SELECT COUNT(*) 
FROM orders 
WHERE order_status = 'delivered' 
AND order_delivered_customer_date > order_estimated_delivery_date;
