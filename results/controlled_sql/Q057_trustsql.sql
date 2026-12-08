SELECT 
    AVG(order_items.freight_value) AS average_shipping_charge_per_order
FROM 
    order_items
GROUP BY 
    order_items.order_id;
