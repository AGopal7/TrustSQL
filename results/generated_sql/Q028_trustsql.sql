WITH order_revenue AS (
    SELECT
        o.customer_state,
        SUM(oi.price) AS total_merchandise_revenue
    FROM
        orders o
    JOIN
        order_items oi ON o.order_id = oi.order_id
    GROUP BY
        o.customer_state
)
SELECT
    customer_state,
    total_merchandise_revenue
FROM
    order_revenue
ORDER BY
    total_merchandise_revenue DESC
LIMIT 1;
