SELECT SUM(price) AS merchandise_revenue_2017
FROM order_items
WHERE DATE_PART('year', shipping_limit_date) = 2017;
