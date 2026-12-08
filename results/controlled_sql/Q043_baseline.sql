SELECT AVG(price + freight_value) AS average_order_value
FROM order_items
JOIN orders ON order_items.order_id = orders.order_id
WHERE DATE_PART('year', orders.order_purchase_timestamp) = 2018;
