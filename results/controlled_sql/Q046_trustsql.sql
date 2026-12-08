WITH delivered_orders AS (
    SELECT 
        order_id,
        order_delivered_customer_date,
        order_estimated_delivery_date
    FROM 
        orders
    WHERE 
        order_status = 'delivered'
        AND order_delivered_customer_date IS NOT NULL
),
late_delivered_orders AS (
    SELECT 
        order_id
    FROM 
        delivered_orders
    WHERE 
        order_delivered_customer_date > order_estimated_delivery_date
)
SELECT 
    (COUNT(late_delivered_orders.order_id) * 100.0 / COUNT(delivered_orders.order_id)) AS late_delivery_percentage
FROM 
    delivered_orders
LEFT JOIN 
    late_delivered_orders 
ON 
    delivered_orders.order_id = late_delivered_orders.order_id;
