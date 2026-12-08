SELECT 
    EXTRACT(MONTH FROM orders.order_purchase_timestamp) AS purchase_month,
    AVG(order_reviews.review_score) AS average_review_score
FROM 
    orders
JOIN 
    order_reviews ON orders.order_id = order_reviews.order_id
LEFT JOIN 
    geolocation ON orders.geolocation_zip_code_prefix = geolocation.geolocation_zip_code_prefix
WHERE 
    orders.order_status = 'delivered'
GROUP BY 
    purchase_month
ORDER BY 
    average_review_score DESC
LIMIT 1;
