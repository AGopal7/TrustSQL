SELECT 
    c.customer_state,
    COUNT(DISTINCT o.order_id) AS order_count
FROM 
    orders o
JOIN 
    customers c ON o.customer_id = c.customer_id
GROUP BY 
    c.customer_state
ORDER BY 
    order_count DESC
LIMIT 1;
