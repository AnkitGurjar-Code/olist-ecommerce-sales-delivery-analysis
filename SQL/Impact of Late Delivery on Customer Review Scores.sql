WITH order_review_agg AS (
    SELECT
        order_id,
        AVG(review_score) AS avg_order_review
    FROM order_reviews
    GROUP BY order_id
),
delivery_status AS (
    SELECT
        o.order_id,
        CASE
            WHEN DATEDIFF(o.order_delivered_customer_date, o.order_estimated_delivery_date) > 0
            THEN 'Late'
            ELSE 'On Time / Early'
        END AS delivery_flag,
        r.avg_order_review
    FROM orders AS o
    JOIN order_review_agg AS r
        ON o.order_id = r.order_id
    WHERE o.order_status = 'delivered'
      AND o.order_delivered_customer_date IS NOT NULL
      AND o.order_estimated_delivery_date IS NOT NULL
)
SELECT
    delivery_flag,
    COUNT(order_id) AS total_reviewed_orders,
    ROUND(AVG(avg_order_review), 2) AS avg_review_score,
    ROUND(SUM(CASE WHEN avg_order_review <= 2 THEN 1 ELSE 0 END) * 100.0 / NULLIF(COUNT(order_id), 0), 2) AS low_rating_pct
FROM delivery_status
GROUP BY delivery_flag;