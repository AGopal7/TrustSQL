SELECT AVG(price) AS average_order_value
FROM order_items
WHERE freight_value = 0;
