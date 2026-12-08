SELECT SUM(price) AS merchandise_revenue_2017
FROM order_items
JOIN orders ON order_items.order_id = orders.order_id
WHERE DATE_PART('year', orders.order_purchase_timestamp) = 2017;
