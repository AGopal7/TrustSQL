SELECT t2.product_category_name_english 
FROM order_items AS t1
JOIN products AS t2 ON t1.product_id = t2.product_id
GROUP BY t2.product_category_name_english
ORDER BY COUNT(t1.order_item_id) DESC
LIMIT 1;
