WITH yearly_sales AS (
    SELECT
        EXTRACT(YEAR FROM orders.order_purchase_timestamp) AS order_year,
        SUM(order_items.price) AS total_sales
    FROM
        orders
    JOIN
        order_items ON orders.order_id = order_items.order_id
    GROUP BY
        order_year
),
yearly_payments AS (
    SELECT
        EXTRACT(YEAR FROM order_payments.payment_time) AS payment_year,
        SUM(order_payments.payment_value) AS total_payments
    FROM
        order_payments
    GROUP BY
        payment_year
)
SELECT
    ysa.order_year,
    ysa.total_sales,
    ypa.total_payments
FROM
    yearly_sales AS ysa
LEFT JOIN
    yearly_payments AS ypa ON ysa.order_year = ypa.payment_year
ORDER BY
    ysa.order_year;
