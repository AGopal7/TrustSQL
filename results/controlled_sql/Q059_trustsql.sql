WITH yearly_data AS (
    SELECT
        EXTRACT(YEAR FROM orders.order_purchase_timestamp) AS order_year,
        SUM(order_items.price) AS total_sales,
        SUM(order_payments.payment_value) AS total_customer_payments
    FROM
        orders
    JOIN
        order_items ON orders.order_id = order_items.order_id
    JOIN
        order_payments ON orders.order_id = order_payments.order_id
    GROUP BY
        order_year
)
SELECT
    order_year,
    total_sales AS revenue,
    total_customer_payments AS amount_paid
FROM
    yearly_data
ORDER BY
    order_year;
