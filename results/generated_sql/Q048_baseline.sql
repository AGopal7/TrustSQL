SELECT t2.product_category_name_english 
FROM orders AS t1
JOIN order_items AS t3 ON t1.order_id = t3.order_id
JOIN products AS t2 ON t3.product_id = t2.product_id
GROUP BY t2.product_category_name_english
ORDER BY AVG(t3.price) DESC
LIMIT 1;
