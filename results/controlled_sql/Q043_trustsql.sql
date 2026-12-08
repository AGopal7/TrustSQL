SELECT 
    AVG(order_merchandise_value) AS average_order_value
FROM (
    SELECT 
        order_id,
        SUM(price) AS order_merchandise_value
    FROM 
        order_items
    JOIN 
        orders ON order_items.order_id = orders.order_id
    WHERE 
        orders.order_purchase_timestamp >= '2018-01-01' 
        AND orders.order_purchase_timestamp < '2019-01-01'
    GROUP BY 
        order_id
) AS order_merchandise_totals;
