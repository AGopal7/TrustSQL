SELECT 
    g.geolocation_state,
    SUM(oit.price) AS total_sales
FROM 
    orders o
JOIN 
    order_items oit ON o.order_id = oit.order_id
JOIN 
    geolocation g ON o.geolocation_zip_code_prefix = g.geolocation_zip_code_prefix
GROUP BY 
    g.geolocation_state
ORDER BY 
    total_sales DESC
LIMIT 1;
