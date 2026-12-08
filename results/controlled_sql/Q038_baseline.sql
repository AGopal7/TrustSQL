SELECT EXTRACT(MONTH FROM o.order_purchase_timestamp) AS purchase_month, AVG(ordr.review_score) AS avg_review_score
FROM orders o
JOIN order_reviews ordr ON o.order_id = ordr.order_id
GROUP BY purchase_month
ORDER BY avg_review_score DESC
LIMIT 1;
