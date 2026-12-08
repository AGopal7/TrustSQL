SELECT 
    t3.product_category_name_english,
    SUM(t1.price) AS total_revenue
FROM 
    order_items t1
JOIN 
    products t2 ON t1.product_id = t2.product_id
JOIN 
    product_category_translation t3 ON t2.product_category_name = t3.product_category_name
GROUP BY 
    t3.product_category_name_english
ORDER BY 
    total_revenue DESC
LIMIT 1;
