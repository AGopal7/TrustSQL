SELECT COUNT(*) 
FROM orders 
WHERE order_delivered_customer_date > order_estimated_delivery_date;
