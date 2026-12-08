WITH delivered_orders AS (
    SELECT
        COUNT(DISTINCT order_id) AS total_delivered_order_count
    FROM
        orders
    WHERE
        order_status = 'delivered'
        AND order_delivered_customer_date IS NOT NULL
),
late_delivered_orders AS (
    SELECT
        COUNT(DISTINCT order_id) AS late_delivery_count
    FROM
        orders
    WHERE
        order_status = 'delivered'
        AND order_delivered_customer_date IS NOT NULL
        AND order_delivered_customer_date > order_estimated_delivery_date
)
SELECT
    (late_delivery_count::decimal / total_delivered_order_count) * 100 AS late_delivery_percentage
FROM
    delivered_orders,
    late_delivered_orders;
