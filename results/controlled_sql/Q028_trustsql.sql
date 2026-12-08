SELECT 
    c.customer_state,
    SUM(oi.price) AS merchandise_revenue
FROM 
    orders o
JOIN 
    customers c ON o.customer_id = c.customer_id
JOIN 
    order_items oi ON o.order_id = oi.order_id
GROUP BY 
    c.customer_state
ORDER BY 
    merchandise_revenue DESC
LIMIT 1;
