SELECT 
    AVG(
        EXTRACT(EPOCH FROM (o.order_delivered_customer_date - o.order_purchase_timestamp)) / 86400.0
    ) AS average_delivery_days
FROM 
    orders o
WHERE 
    EXTRACT(YEAR FROM o.order_purchase_timestamp) = 2018
    AND o.order_delivered_customer_date IS NOT NULL;
