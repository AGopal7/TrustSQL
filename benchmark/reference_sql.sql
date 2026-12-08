-- ============================================================
-- TrustSQL Gold / Reference SQL
-- Olist Benchmark
-- ============================================================


-- Q001
-- How many orders are in the dataset?

SELECT COUNT(DISTINCT order_id) AS order_count
FROM orders;


-- Q002
-- How many products are in the product catalog?

SELECT COUNT(DISTINCT product_id) AS product_count
FROM products;


-- Q003
-- How many sellers are in the dataset?

SELECT COUNT(DISTINCT seller_id) AS seller_count
FROM sellers;


-- Q004
-- How many order items are recorded?

SELECT COUNT(*) AS order_item_count
FROM order_items;


-- Q005
-- How many payment records are recorded?

SELECT COUNT(*) AS payment_record_count
FROM order_payments;


-- Q006
-- How many reviews are recorded?

SELECT COUNT(*) AS review_count
FROM order_reviews;


-- Q007
-- How many orders have a delivered status?

SELECT COUNT(DISTINCT order_id) AS delivered_order_count
FROM orders
WHERE order_status = 'delivered';


-- Q008
-- How many orders have a canceled status?

SELECT COUNT(DISTINCT order_id) AS canceled_order_count
FROM orders
WHERE order_status = 'canceled';


-- Q009
-- How many distinct payment types are used?

SELECT COUNT(DISTINCT payment_type) AS payment_type_count
FROM order_payments;


-- Q010
-- How many distinct product categories are represented
-- in the products table?

SELECT COUNT(DISTINCT product_category_name) AS product_category_count
FROM products
WHERE product_category_name IS NOT NULL;
-- ============================================================
-- Q011-Q020: Aggregations
-- ============================================================


-- Q011
-- What is the total merchandise revenue excluding freight?

SELECT SUM(price) AS gross_revenue
FROM order_items;


-- Q012
-- What is the total freight value across all order items?

SELECT SUM(freight_value) AS freight_revenue
FROM order_items;


-- Q013
-- What is the total merchandise value including freight?

SELECT SUM(price + freight_value) AS total_order_item_value
FROM order_items;


-- Q014
-- What is the total amount recorded in customer payments?

SELECT SUM(payment_value) AS total_payments
FROM order_payments;


-- Q015
-- What is the average review score?

SELECT AVG(review_score) AS average_review_score
FROM order_reviews;


-- Q016
-- What is the average product price across order items?

SELECT AVG(price) AS average_product_price
FROM order_items;


-- Q017
-- What is the average freight value per order item?

SELECT AVG(freight_value) AS average_freight_value
FROM order_items;


-- Q018
-- What is the highest payment value recorded?

SELECT MAX(payment_value) AS highest_payment_value
FROM order_payments;


-- Q019
-- What is the highest product price recorded in an order item?

SELECT MAX(price) AS highest_product_price
FROM order_items;


-- Q020
-- What is the average number of payment installments?

SELECT AVG(payment_installments) AS average_payment_installments
FROM order_payments;
-- ============================================================
-- Q021-Q030: Joins
-- ============================================================


-- Q021
-- Which customer state has the most orders?

SELECT
    c.customer_state,
    COUNT(DISTINCT o.order_id) AS order_count
FROM orders o
JOIN customers c
    ON o.customer_id = c.customer_id
GROUP BY c.customer_state
ORDER BY order_count DESC, c.customer_state
LIMIT 1;


-- Q022
-- Which seller state has the most order items sold?

SELECT
    s.seller_state,
    COUNT(*) AS order_items_sold
FROM order_items oi
JOIN sellers s
    ON oi.seller_id = s.seller_id
GROUP BY s.seller_state
ORDER BY order_items_sold DESC, s.seller_state
LIMIT 1;


-- Q023
-- Which English product category has the highest merchandise revenue?

SELECT
    pct.product_category_name_english,
    SUM(oi.price) AS gross_revenue
FROM order_items oi
JOIN products p
    ON oi.product_id = p.product_id
JOIN product_category_translation pct
    ON p.product_category_name = pct.product_category_name
GROUP BY pct.product_category_name_english
ORDER BY gross_revenue DESC, pct.product_category_name_english
LIMIT 1;


-- Q024
-- Which English product category has the largest number of order items sold?

SELECT
    pct.product_category_name_english,
    COUNT(*) AS order_items_sold
FROM order_items oi
JOIN products p
    ON oi.product_id = p.product_id
JOIN product_category_translation pct
    ON p.product_category_name = pct.product_category_name
GROUP BY pct.product_category_name_english
ORDER BY order_items_sold DESC, pct.product_category_name_english
LIMIT 1;


-- Q025
-- Which seller has the highest merchandise revenue?

SELECT
    seller_id,
    SUM(price) AS gross_revenue
FROM order_items
GROUP BY seller_id
ORDER BY gross_revenue DESC, seller_id
LIMIT 1;


-- Q026
-- How many orders contain more than one order item?

SELECT COUNT(*) AS multi_item_order_count
FROM (
    SELECT order_id
    FROM order_items
    GROUP BY order_id
    HAVING COUNT(*) > 1
) AS multi_item_orders;


-- Q027
-- What is the average review score for delivered orders?

SELECT AVG(r.review_score) AS average_review_score
FROM order_reviews r
JOIN orders o
    ON r.order_id = o.order_id
WHERE o.order_status = 'delivered';


-- Q028
-- Which customer state generated the highest merchandise revenue?

SELECT
    c.customer_state,
    SUM(oi.price) AS gross_revenue
FROM order_items oi
JOIN orders o
    ON oi.order_id = o.order_id
JOIN customers c
    ON o.customer_id = c.customer_id
GROUP BY c.customer_state
ORDER BY gross_revenue DESC, c.customer_state
LIMIT 1;


-- Q029
-- Which payment type accounts for the highest total payment value?

SELECT
    payment_type,
    SUM(payment_value) AS total_payment_value
FROM order_payments
GROUP BY payment_type
ORDER BY total_payment_value DESC, payment_type
LIMIT 1;


-- Q030
-- Which English product category has the highest average review score?

SELECT
    pct.product_category_name_english,
    AVG(r.review_score) AS average_review_score
FROM order_reviews r
JOIN order_items oi
    ON r.order_id = oi.order_id
JOIN products p
    ON oi.product_id = p.product_id
JOIN product_category_translation pct
    ON p.product_category_name = pct.product_category_name
GROUP BY pct.product_category_name_english
ORDER BY average_review_score DESC,
         pct.product_category_name_english
LIMIT 1;

-- ============================================================
-- Q031-Q038: Time-Based Analysis
-- ============================================================


-- Q031
-- How many orders were purchased in 2017?

SELECT COUNT(DISTINCT order_id) AS order_count_2017
FROM orders
WHERE order_purchase_timestamp >= '2017-01-01'
  AND order_purchase_timestamp < '2018-01-01';


-- Q032
-- How many orders were purchased in 2018?

SELECT COUNT(DISTINCT order_id) AS order_count_2018
FROM orders
WHERE order_purchase_timestamp >= '2018-01-01'
  AND order_purchase_timestamp < '2019-01-01';


-- Q033
-- What was the merchandise revenue in 2017?

SELECT SUM(oi.price) AS gross_revenue_2017
FROM order_items oi
JOIN orders o
    ON oi.order_id = o.order_id
WHERE o.order_purchase_timestamp >= '2017-01-01'
  AND o.order_purchase_timestamp < '2018-01-01';


-- Q034
-- What was the merchandise revenue in 2018?

SELECT SUM(oi.price) AS gross_revenue_2018
FROM order_items oi
JOIN orders o
    ON oi.order_id = o.order_id
WHERE o.order_purchase_timestamp >= '2018-01-01'
  AND o.order_purchase_timestamp < '2019-01-01';


-- Q035
-- Which month had the largest number of orders?

SELECT
    DATE_TRUNC('month', order_purchase_timestamp) AS purchase_month,
    COUNT(DISTINCT order_id) AS order_count
FROM orders
GROUP BY DATE_TRUNC('month', order_purchase_timestamp)
ORDER BY order_count DESC, purchase_month
LIMIT 1;


-- Q036
-- Which month had the highest merchandise revenue?

SELECT
    DATE_TRUNC('month', o.order_purchase_timestamp) AS purchase_month,
    SUM(oi.price) AS gross_revenue
FROM orders o
JOIN order_items oi
    ON o.order_id = oi.order_id
GROUP BY DATE_TRUNC('month', o.order_purchase_timestamp)
ORDER BY gross_revenue DESC, purchase_month
LIMIT 1;


-- Q037
-- What was the average number of orders per month in 2017?

WITH monthly_orders AS (
    SELECT
        DATE_TRUNC('month', order_purchase_timestamp) AS purchase_month,
        COUNT(DISTINCT order_id) AS order_count
    FROM orders
    WHERE order_purchase_timestamp >= '2017-01-01'
      AND order_purchase_timestamp < '2018-01-01'
    GROUP BY DATE_TRUNC('month', order_purchase_timestamp)
)
SELECT AVG(order_count) AS average_monthly_orders_2017
FROM monthly_orders;


-- Q038
-- Which purchase month had the highest average review score?

SELECT
    DATE_TRUNC('month', o.order_purchase_timestamp) AS purchase_month,
    AVG(r.review_score) AS average_review_score
FROM orders o
JOIN order_reviews r
    ON o.order_id = r.order_id
GROUP BY DATE_TRUNC('month', o.order_purchase_timestamp)
ORDER BY average_review_score DESC, purchase_month
LIMIT 1;

-- ============================================================
-- Q039-Q050: Business Metrics
-- ============================================================


-- Q039
-- How many unique customers placed orders?

SELECT COUNT(DISTINCT c.customer_unique_id) AS unique_customer_count
FROM orders o
JOIN customers c
    ON o.customer_id = c.customer_id;


-- Q040
-- How many unique customers placed more than one order?

SELECT COUNT(*) AS repeat_customer_count
FROM (
    SELECT c.customer_unique_id
    FROM orders o
    JOIN customers c
        ON o.customer_id = c.customer_id
    GROUP BY c.customer_unique_id
    HAVING COUNT(DISTINCT o.order_id) > 1
) AS repeat_customers;


-- Q041
-- What is the average order value excluding freight?

WITH order_values AS (
    SELECT
        order_id,
        SUM(price) AS merchandise_value
    FROM order_items
    GROUP BY order_id
)
SELECT AVG(merchandise_value) AS average_order_value
FROM order_values;


-- Q042
-- What was the average order value in 2017?

WITH order_values AS (
    SELECT
        oi.order_id,
        SUM(oi.price) AS merchandise_value
    FROM order_items oi
    JOIN orders o
        ON oi.order_id = o.order_id
    WHERE o.order_purchase_timestamp >= '2017-01-01'
      AND o.order_purchase_timestamp < '2018-01-01'
    GROUP BY oi.order_id
)
SELECT AVG(merchandise_value) AS average_order_value_2017
FROM order_values;


-- Q043
-- What was the average order value in 2018?

WITH order_values AS (
    SELECT
        oi.order_id,
        SUM(oi.price) AS merchandise_value
    FROM order_items oi
    JOIN orders o
        ON oi.order_id = o.order_id
    WHERE o.order_purchase_timestamp >= '2018-01-01'
      AND o.order_purchase_timestamp < '2019-01-01'
    GROUP BY oi.order_id
)
SELECT AVG(merchandise_value) AS average_order_value_2018
FROM order_values;


-- Q044
-- What is the average delivery time in days for delivered orders?

SELECT AVG(
    EXTRACT(
        EPOCH FROM (
            order_delivered_customer_date
            - order_purchase_timestamp
        )
    ) / 86400.0
) AS average_delivery_days
FROM orders
WHERE order_status = 'delivered'
  AND order_delivered_customer_date IS NOT NULL;


-- Q045
-- How many delivered orders arrived after their estimated delivery date?

SELECT COUNT(DISTINCT order_id) AS late_delivery_count
FROM orders
WHERE order_status = 'delivered'
  AND order_delivered_customer_date IS NOT NULL
  AND order_delivered_customer_date
      > order_estimated_delivery_date;


-- Q046
-- What percentage of delivered orders arrived late?

SELECT
    100.0 *
    COUNT(*) FILTER (
        WHERE order_delivered_customer_date
              > order_estimated_delivery_date
    )
    / COUNT(*) AS late_delivery_percentage
FROM orders
WHERE order_status = 'delivered'
  AND order_delivered_customer_date IS NOT NULL;


-- Q047
-- Which customer state has the highest average order value?

WITH order_values AS (
    SELECT
        o.order_id,
        c.customer_state,
        SUM(oi.price) AS merchandise_value
    FROM orders o
    JOIN customers c
        ON o.customer_id = c.customer_id
    JOIN order_items oi
        ON o.order_id = oi.order_id
    GROUP BY
        o.order_id,
        c.customer_state
)
SELECT
    customer_state,
    AVG(merchandise_value) AS average_order_value
FROM order_values
GROUP BY customer_state
ORDER BY average_order_value DESC, customer_state
LIMIT 1;


-- Q048
-- Which English product category has the highest average order value?

WITH category_order_values AS (
    SELECT
        oi.order_id,
        pct.product_category_name_english,
        SUM(oi.price) AS merchandise_value
    FROM order_items oi
    JOIN products p
        ON oi.product_id = p.product_id
    JOIN product_category_translation pct
        ON p.product_category_name =
           pct.product_category_name
    GROUP BY
        oi.order_id,
        pct.product_category_name_english
)
SELECT
    product_category_name_english,
    AVG(merchandise_value) AS average_order_value
FROM category_order_values
GROUP BY product_category_name_english
ORDER BY average_order_value DESC,
         product_category_name_english
LIMIT 1;


-- Q049
-- What is the average merchandise value of delivered orders?

WITH delivered_order_values AS (
    SELECT
        oi.order_id,
        SUM(oi.price) AS merchandise_value
    FROM order_items oi
    JOIN orders o
        ON oi.order_id = o.order_id
    WHERE o.order_status = 'delivered'
    GROUP BY oi.order_id
)
SELECT AVG(merchandise_value)
       AS average_delivered_order_value
FROM delivered_order_values;


-- Q050
-- What is the average delivery time for orders purchased in 2018?

SELECT AVG(
    EXTRACT(
        EPOCH FROM (
            order_delivered_customer_date
            - order_purchase_timestamp
        )
    ) / 86400.0
) AS average_delivery_days_2018
FROM orders
WHERE order_purchase_timestamp >= '2018-01-01'
  AND order_purchase_timestamp < '2019-01-01'
  AND order_status = 'delivered'
  AND order_delivered_customer_date IS NOT NULL;

-- Q051
-- What are total sales in the dataset?
-- Sales means merchandise revenue excluding freight.
 
SELECT SUM(price) AS total_sales
FROM order_items;
 
 
-- Q052
-- How many customers made purchases?
-- Count underlying customers using customer_unique_id.
 
SELECT COUNT(DISTINCT c.customer_unique_id) AS customer_count
FROM orders o
JOIN customers c
ON o.customer_id = c.customer_id;
 
 
-- Q053
-- What is the average purchase value?
-- Purchase value means merchandise value per order.
 
WITH order_values AS (
SELECT
order_id,
SUM(price) AS merchandise_value
FROM order_items
GROUP BY order_id
)
SELECT AVG(merchandise_value) AS average_purchase_value
FROM order_values;
 
 
-- Q054
-- How much did customers pay in total?
 
SELECT SUM(payment_value) AS total_customer_payments
FROM order_payments;
 
 
-- Q055
-- What is the average customer rating?
 
SELECT AVG(review_score) AS average_customer_rating
FROM order_reviews;
 
-- Q056
-- How many completed deliveries are there?
-- Semantic rule: completed delivery means order_status = 'delivered'.

SELECT COUNT(DISTINCT order_id) AS completed_delivery_count
FROM orders
WHERE order_status = 'delivered';


-- Q057
-- What is the average shipping charge per order?
-- Aggregate freight to order grain before averaging.

WITH order_freight AS (
    SELECT
        order_id,
        SUM(freight_value) AS shipping_charge
    FROM order_items
    GROUP BY order_id
)
SELECT AVG(shipping_charge) AS average_shipping_charge_per_order
FROM order_freight;


-- Q058
-- Which state has the highest sales?
-- Interpret state as customer state and sales as merchandise revenue.

SELECT
    c.customer_state,
    SUM(oi.price) AS total_sales
FROM order_items oi
JOIN orders o
    ON oi.order_id = o.order_id
JOIN customers c
    ON o.customer_id = c.customer_id
GROUP BY c.customer_state
ORDER BY total_sales DESC, c.customer_state
LIMIT 1;


-- Q059
-- For each year what were total sales and total customer payments?
-- Aggregate each one-to-many table to order grain before combining.

WITH item_totals AS (
    SELECT
        order_id,
        SUM(price) AS merchandise_value
    FROM order_items
    GROUP BY order_id
),
payment_totals AS (
    SELECT
        order_id,
        SUM(payment_value) AS payment_value
    FROM order_payments
    GROUP BY order_id
)
SELECT
    EXTRACT(YEAR FROM o.order_purchase_timestamp)::INTEGER
        AS purchase_year,
    SUM(COALESCE(i.merchandise_value, 0))
        AS total_sales,
    SUM(COALESCE(p.payment_value, 0))
        AS total_customer_payments
FROM orders o
LEFT JOIN item_totals i
    ON o.order_id = i.order_id
LEFT JOIN payment_totals p
    ON o.order_id = p.order_id
GROUP BY
    EXTRACT(YEAR FROM o.order_purchase_timestamp)
ORDER BY purchase_year;


-- Q060
-- What were total merchandise revenue and total payment value
-- for delivered orders?
-- Aggregate separately before joining to prevent fan-out.

WITH delivered_orders AS (
    SELECT order_id
    FROM orders
    WHERE order_status = 'delivered'
),
item_totals AS (
    SELECT
        oi.order_id,
        SUM(oi.price) AS merchandise_value
    FROM order_items oi
    JOIN delivered_orders d
        ON oi.order_id = d.order_id
    GROUP BY oi.order_id
),
payment_totals AS (
    SELECT
        op.order_id,
        SUM(op.payment_value) AS payment_value
    FROM order_payments op
    JOIN delivered_orders d
        ON op.order_id = d.order_id
    GROUP BY op.order_id
)
SELECT
    SUM(COALESCE(i.merchandise_value, 0))
        AS delivered_merchandise_revenue,
    SUM(COALESCE(p.payment_value, 0))
        AS delivered_payment_value
FROM delivered_orders d
LEFT JOIN item_totals i
    ON d.order_id = i.order_id
LEFT JOIN payment_totals p
    ON d.order_id = p.order_id;