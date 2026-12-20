WITH order_review_agg AS (
    SELECT
        order_id,
        AVG(review_score) AS avg_order_review
    FROM order_reviews
    GROUP BY order_id
),
order_category AS (
    SELECT DISTINCT
        o.order_id,
        COALESCE(c.product_category_name_english, p.product_category_name, 'Unknown') AS category_name
    FROM orders AS o
    JOIN order_items AS it
        ON o.order_id = it.order_id
    LEFT JOIN products AS p
        ON it.product_id = p.product_id
    LEFT JOIN category_translation AS c
        ON p.product_category_name = c.product_category_name
    WHERE o.order_status = 'delivered'
)
SELECT
    oc.category_name,
    COUNT(oc.order_id) AS reviewed_orders,
    ROUND(AVG(r.avg_order_review), 2) AS avg_review_score
FROM order_category AS oc
JOIN order_review_agg AS r
    ON oc.order_id = r.order_id
GROUP BY oc.category_name
HAVING COUNT(oc.order_id) >= 100
ORDER BY avg_review_score ASC
LIMIT 10;