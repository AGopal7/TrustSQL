SELECT seller_id 
FROM order_items 
GROUP BY seller_id 
ORDER BY SUM(price) DESC 
LIMIT 1;
