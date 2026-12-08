SELECT 
    TO_CHAR(order_purchase_timestamp, 'YYYY-MM') AS month,
    SUM(order_items.price) AS merchandise_revenue
FROM 
    order_items
JOIN 
    orders ON order_items.order_id = orders.order_id
GROUP BY 
    TO_CHAR(order_purchase_timestamp, 'YYYY-MM')
ORDER BY 
    merchandise_revenue DESC
LIMIT 1;
