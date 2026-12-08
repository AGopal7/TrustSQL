WITH order_item_aggregates AS (
    SELECT
        p.product_category_name_english,
        o.order_id,
        SUM(order_items.price) AS order_merchandise_value,
        COUNT(order_items.order_item_id) AS order_item_count
    FROM
        order_items
    JOIN
        products p ON order_items.product_id = p.product_id
    JOIN
        order_payments op ON order_items.order_id = op.order_id
    JOIN
        orders o ON order_items.order_id = o.order_id
    JOIN
        product_category_translation pcat ON p.product_category_name = pcat.product_category_name
    GROUP BY
        p.product_category_name_english,
        o.order_id
)
SELECT
    product_category_name_english,
    SUM(order_merchandise_value) / SUM(order_item_count) AS average_order_value
FROM
    order_item_aggregates
GROUP BY
    product_category_name_english
ORDER BY
    average_order_value DESC
LIMIT 1;
