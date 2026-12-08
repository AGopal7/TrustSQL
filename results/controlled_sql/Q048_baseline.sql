SELECT p.product_category_name_english 
FROM products p
JOIN order_items oi ON p.product_id = oi.product_id
GROUP BY p.product_category_name_english
ORDER BY AVG(oi.price) DESC
LIMIT 1;
