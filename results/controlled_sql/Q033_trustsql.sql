SELECT SUM(order_items.price) AS merchandise_revenue
FROM order_items
JOIN orders ON order_items.order_id = orders.order_id
WHERE EXTRACT(YEAR FROM orders.order_purchase_timestamp) = 2017;
