SELECT 
    DATE_TRUNC('month', orders.order_purchase_timestamp) AS order_month,
    COUNT(orders.order_id) AS order_count
FROM 
    orders
GROUP BY 
    DATE_TRUNC('month', orders.order_purchase_timestamp)
ORDER BY 
    order_count DESC
LIMIT 1;
