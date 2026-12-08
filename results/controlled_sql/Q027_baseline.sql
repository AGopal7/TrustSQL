SELECT AVG(review_score) AS average_review_score
FROM order_reviews
JOIN orders ON order_reviews.order_id = orders.order_id
WHERE orders.order_status = 'delivered';
