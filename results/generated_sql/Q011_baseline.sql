SELECT SUM(price) AS total_merchandise_revenue 
FROM order_items 
GROUP BY order_id;
