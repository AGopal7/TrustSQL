SELECT 
EXTRACT(YEAR FROM order_purchase_timestamp) AS year,
EXTRACT(MONTH FROM order_purchase_timestamp) AS month,
AVG(1) AS average_orders_per_month
FROM 
orders
WHERE 
EXTRACT(YEAR FROM order_purchase_timestamp) = 2017
GROUP BY 
year, month;
