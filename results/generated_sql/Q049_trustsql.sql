SELECT 
    AVG(order_merchandise_value) AS average_merchandise_value
FROM (
    SELECT 
        order_id,
        SUM(price) AS order_merchandise_value
    FROM 
        order_items
    WHERE 
        order_id IN (
            SELECT 
                order_id
            FROM 
                orders
            WHERE 
                order_status = 'delivered'
        )
    GROUP BY 
        order_id
) AS order_merchandise_totals;
