SELECT 
    c.customer_state,
    AVG(order_items.price) AS average_order_value
FROM 
    orders o
JOIN 
    customers c ON o.customer_id = c.customer_id
JOIN 
    order_items oi ON o.order_id = oi.order_id
GROUP BY 
    c.customer_state
ORDER BY 
    average_order_value DESC
LIMIT 1;
