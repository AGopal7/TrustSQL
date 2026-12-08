SELECT order_id, AVG(price) AS average_freight_value_per_order_item
FROM order_items
GROUP BY order_id;
