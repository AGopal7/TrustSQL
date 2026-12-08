SELECT SUM(price) AS merchandise_revenue_2018
FROM order_items
JOIN orders ON order_items.order_id = orders.order_id
WHERE EXTRACT(YEAR FROM order_items.shipping_limit_date) = 2018;
