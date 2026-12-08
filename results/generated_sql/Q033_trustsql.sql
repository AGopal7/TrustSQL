SELECT 
    SUM(order_items.price) AS merchandise_revenue
FROM 
    order_items
JOIN 
    orders ON order_items.order_id = orders.order_id
WHERE 
    orders.order_purchase_timestamp >= '2017-01-01' 
    AND orders.order_purchase_timestamp < '2018-01-01';
