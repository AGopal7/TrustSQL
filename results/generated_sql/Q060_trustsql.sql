-- Define the delivered orders
WITH delivered_orders AS (
    SELECT order_id
    FROM orders
    WHERE order_status = 'delivered'
      AND order_delivered_customer_date IS NOT NULL
)

-- Calculate total merchandise revenue for delivered orders
SELECT 
    SUM(order_items.price) AS total_merchandise_revenue
FROM 
    order_items
JOIN 
    delivered_orders ON order_items.order_id = delivered_orders.order_id
JOIN 
    order_payments ON order_items.order_id = order_payments.order_id
GROUP BY 
    order_items.order_id;

-- Calculate total payment value for delivered orders
SELECT 
    SUM(order_payments.payment_value) AS total_payment_value
FROM 
    order_payments
JOIN 
    delivered_orders ON order_payments.order_id = delivered_orders.order_id
GROUP BY 
    order_payments.order_id;
