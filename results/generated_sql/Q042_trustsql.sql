WITH order_merchandise_value AS (
    SELECT 
        order_id,
        SUM(price) AS order_total
    FROM 
        order_items
    WHERE 
        order_id IN (
            SELECT 
                order_id
            FROM 
                orders
            WHERE 
                order_purchase_timestamp >= '2017-01-01' 
                AND order_purchase_timestamp < '2018-01-01'
        )
    GROUP BY 
        order_id
)
SELECT 
    AVG(order_total) AS average_order_value_2017
FROM 
    order_merchandise_value;
