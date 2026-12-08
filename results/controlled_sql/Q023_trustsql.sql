SELECT 
    pct.product_category_name_english AS english_category,
    SUM(oi.price) AS merchandise_revenue
FROM 
    order_items oi
JOIN 
    products p ON oi.product_id = p.product_id
JOIN 
    product_category_translation pct ON p.product_category_name = pct.product_category_name
GROUP BY 
    pct.product_category_name_english
ORDER BY 
    merchandise_revenue DESC
LIMIT 1;
