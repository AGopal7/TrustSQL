SELECT 
    payment_type,
    SUM(payment_value) AS total_payment_value
FROM 
    order_payments
GROUP BY 
    payment_type
ORDER BY 
    total_payment_value DESC
LIMIT 1;
