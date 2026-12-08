SELECT 
    AVG(order_merchandise_value) AS average_merchandise_value
FROM (
    SELECT 
        o.order_id,
        SUM(oi.price) AS order_merchandise_value
    FROM 
        orders o
    JOIN 
        order_items oi ON o.order_id = oi.order_id
    WHERE 
        o.order_status = 'delivered'
    GROUP BY 
        o.order_id
) AS delivered_orders;
