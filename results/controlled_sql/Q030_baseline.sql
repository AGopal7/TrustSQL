SELECT t2.product_category_name_english 
FROM orders AS t1
JOIN order_items AS t2 ON t1.order_id = t2.order_id
JOIN products AS t3 ON t2.product_id = t3.product_id
JOIN order_reviews AS t4 ON t1.order_id = t4.order_id
GROUP BY t2.product_category_name_english
ORDER BY AVG(t4.review_score) DESC
LIMIT 1;
