WITH monthly_reviews AS (
    SELECT
        DATE_TRUNC('month', o.order_purchase_timestamp) AS purchase_month,
        AVG(or.review_score) AS avg_review_score
    FROM
        orders o
    JOIN
        order_reviews or ON o.order_id = or.order_id
    GROUP BY
        purchase_month
)
SELECT
    purchase_month,
    avg_review_score
FROM
    monthly_reviews
ORDER BY
    avg_review_score DESC
LIMIT 1;
