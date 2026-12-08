WITH english_categories AS (
  SELECT
    p.product_id,
    pt.product_category_name_english
  FROM
    products p
  LEFT JOIN
    product_category_translation pt
  ON
    p.product_category_name = pt.product_category_name
)
SELECT
  ec.product_category_name_english,
  COUNT(oi.order_item_id) AS item_count
FROM
  order_items oi
JOIN
  english_categories ec
ON
  oi.product_id = ec.product_id
GROUP BY
  ec.product_category_name_english
ORDER BY
  item_count DESC
LIMIT 1;
