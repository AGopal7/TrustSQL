SELECT 
    t.product_category_name_english,
    AVG(or.review_score) AS avg_review_score
FROM 
    orders o
JOIN 
    order_reviews or ON o.order_id = or.order_id
JOIN 
    order_items oi ON o.order_id = oi.order_id
JOIN 
    products p ON oi.product_id = p.product_id
JOIN 
    product_category_translation t ON p.product_category_name = t.product_category_name
WHERE 
    t.product_category_name_english IS NOT NULL
GROUP BY 
    t.product_category_name_english
ORDER BY 
    avg_review_score DESC
LIMIT 1;
