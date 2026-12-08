SELECT 
    EXTRACT(MONTH FROM order_purchase_timestamp) AS month,
    COUNT(order_id) AS monthly_order_count
FROM 
    orders
WHERE 
    EXTRACT(YEAR FROM order_purchase_timestamp) = 2017
GROUP BY 
    EXTRACT(MONTH FROM order_purchase_timestamp)
ORDER BY 
    month;
