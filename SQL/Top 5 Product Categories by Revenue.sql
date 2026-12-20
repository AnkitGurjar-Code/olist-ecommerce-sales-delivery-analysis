SELECT
    COALESCE(c.product_category_name_english, p.product_category_name, 'Unknown') AS category_name,
    COUNT(DISTINCT o.order_id) AS total_orders,
    COUNT(it.order_item_id) AS total_items_sold,
    ROUND(SUM(it.price), 2) AS total_revenue
FROM orders AS o
JOIN order_items AS it
    ON o.order_id = it.order_id
LEFT JOIN products AS p
    ON it.product_id = p.product_id
LEFT JOIN category_translation AS c
    ON p.product_category_name = c.product_category_name
WHERE o.order_status = 'delivered'
GROUP BY COALESCE(c.product_category_name_english, p.product_category_name, 'Unknown')
ORDER BY total_revenue DESC
LIMIT 5;