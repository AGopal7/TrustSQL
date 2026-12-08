SELECT 
    order_items.order_id,
    AVG(order_items.freight_value) AS average_freight_value_per_order_item
FROM 
    order_items
GROUP BY 
    order_items.order_id;
