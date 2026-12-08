SELECT 
    SUM(oi.price) AS total_merchandise_revenue,
    SUM(op.payment_value) AS total_payment_value
FROM 
    orders o
JOIN 
    order_items oi ON o.order_id = oi.order_id
JOIN 
    order_payments op ON o.order_id = op.order_id
WHERE 
    o.order_status = 'delivered'
