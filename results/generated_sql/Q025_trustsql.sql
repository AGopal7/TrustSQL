SELECT 
    seller_id,
    SUM(price) AS merchandise_revenue
FROM 
    order_items
GROUP BY 
    seller_id
ORDER BY 
    merchandise_revenue DESC
LIMIT 1;
