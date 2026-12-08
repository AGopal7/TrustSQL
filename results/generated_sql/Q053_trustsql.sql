SELECT 
    AVG(order_merchandise_value) AS average_order_value
FROM 
    (SELECT 
        order_id, 
        SUM(price) AS order_merchandise_value 
     FROM 
        order_items 
     GROUP BY 
        order_id) AS order_item_aggregates;
