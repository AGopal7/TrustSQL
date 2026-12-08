SELECT 
    s.geolocation_state AS seller_state,
    COUNT(oi.order_item_id) AS total_order_items
FROM 
    order_items oi
JOIN 
    sellers s ON oi.seller_id = s.seller_id
GROUP BY 
    s.geolocation_state
ORDER BY 
    total_order_items DESC
LIMIT 1;
