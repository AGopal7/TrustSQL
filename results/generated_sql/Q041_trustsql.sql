WITH order_item_totals AS (
    SELECT 
        order_id,
        SUM(price) AS order_merchandise_value
    FROM 
        order_items
    GROUP BY 
        order_id
)
SELECT 
    AVG(order_merchandise_value) AS average_order_value
FROM 
    order_item_totals;
