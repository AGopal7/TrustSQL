SELECT 
    EXTRACT(YEAR FROM o.order_purchase_timestamp) AS sales_year,
    SUM(oi.price) AS total_sales,
    SUM(op.payment_value) AS total_customer_payments
FROM 
    orders o
JOIN 
    order_items oi ON o.order_id = oi.order_id
JOIN 
    order_payments op ON o.order_id = op.order_id
GROUP BY 
    EXTRACT(YEAR FROM o.order_purchase_timestamp)
ORDER BY 
    sales_year;
