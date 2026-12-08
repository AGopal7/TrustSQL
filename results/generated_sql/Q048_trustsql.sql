SELECT 
    t.product_category_name_english AS category_name,
    AVG(order_items.price) AS average_order_value
FROM 
    order_items
JOIN 
    products ON order_items.product_id = products.product_id
JOIN 
    product_category_translation t ON products.product_category_name = t.product_category_name
GROUP BY 
    t.product_category_name_english
ORDER BY 
    average_order_value DESC
LIMIT 1;
