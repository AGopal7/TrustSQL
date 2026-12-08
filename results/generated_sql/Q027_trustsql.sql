SELECT AVG(order_reviews.review_score) AS average_review_score
FROM orders
JOIN order_reviews ON orders.order_id = order_reviews.order_id
WHERE orders.order_status = 'delivered';
