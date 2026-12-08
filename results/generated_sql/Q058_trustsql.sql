SELECT 
    g.geolocation_state AS state,
    SUM(oi.price) AS total_sales
FROM 
    orders o
JOIN 
    order_items oi ON o.order_id = oi.order_id
JOIN 
    geolocation g ON o.shipping_address_zip_code_prefix = g.geolocation_zip_code_prefix
GROUP BY 
    g.geolocation_state
ORDER BY 
    total_sales DESC
LIMIT 1;
