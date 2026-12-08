SELECT 
 CAST(SUM(CASE WHEN order_delivered_customer_date > order_estimated_delivery_date THEN 1 ELSE 0 END) AS FLOAT) * 100 / COUNT(*)
FROM orders
WHERE order_status = 'delivered'
