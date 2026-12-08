SELECT pct.product_category_name_english
FROM products p
JOIN order_items oi ON p.product_id = oi.product_id
JOIN product_category_translation pct ON p.product_category_name = pct.product_category_name
GROUP BY p.product_category_name_english
ORDER BY SUM(oi.price * oi.freight_value) DESC
LIMIT 1;
