SELECT 
    pct.product_category_name_english AS english_category,
    AVG(or.review_score) AS average_review_score
FROM 
    orders o
JOIN 
    order_items oi ON o.order_id = oi.order_id
JOIN 
    products p ON oi.product_id = p.product_id
JOIN 
    order_reviews or ON o.order_id = or.order_id
JOIN 
    products_to_category_translation pct ON p.product_category_name = pct.product_category_name
GROUP BY 
    pct.product_category_name_english
ORDER BY 
    average_review_score DESC
LIMIT 1;
