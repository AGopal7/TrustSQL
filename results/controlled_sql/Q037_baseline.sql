SELECT 
    EXTRACT(MONTH FROM order_purchase_timestamp) AS month,
    EXTRACT(YEAR FROM order_purchase_timestamp) AS year,
    COUNT(order_id) / 12.0 AS average_orders_per_month
FROM 
    orders
WHERE 
    EXTRACT(YEAR FROM order_purchase_timestamp) = 2017
GROUP BY 
    month, year;
