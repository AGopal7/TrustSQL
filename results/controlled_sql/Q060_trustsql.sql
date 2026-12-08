-- Calculate total merchandise revenue for delivered orders
WITH delivered_orders AS (
    SELECT order_id
    FROM orders
    WHERE order_status = 'delivered'
)
SELECT 
    SUM(order_items.price) AS total_merchandise_revenue,
    SUM(order_payments.payment_value) AS total_payment_value
FROM 
    order_items
JOIN 
    delivered_orders ON order_items.order_id = delivered_orders.order_id
JOIN 
    order_payments ON order_items.order_id = order_payments.order_id;
