SELECT 
    EXTRACT(MONTH FROM order_purchase_timestamp) AS month,
    COUNT(order_id) AS orders_count
FROM 
    orders
WHERE 
    order_purchase_timestamp >= '2017-01-01' 
    AND order_purchase_timestamp < '2018-01-01'
GROUP BY 
    EXTRACT(MONTH FROM order_purchase_timestamp)
ORDER BY 
    month;
