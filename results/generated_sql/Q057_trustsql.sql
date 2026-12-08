SELECT 
    AVG(order_items.freight_value) AS average_shipping_charge_per_order
FROM 
    order_items
JOIN 
    orders ON order_items.order_id = orders.order_id;
