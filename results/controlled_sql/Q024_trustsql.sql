SELECT 
    pct.product_category_name_english AS english_category,
    SUM(oi.quantity) AS total_items_sold
FROM 
    order_items oi
JOIN 
    products p ON oi.product_id = p.product_id
JOIN 
    product_category_translation pct ON p.product_category_name = pct.product_category_name
GROUP BY 
    pct.product_category_name_english
ORDER BY 
    total_items_sold DESC
LIMIT 1;
