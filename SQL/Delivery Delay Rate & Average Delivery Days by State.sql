SELECT
    cs.customer_state,
    COUNT(o.order_id) AS delivered_orders,
    SUM(CASE WHEN DATEDIFF(o.order_delivered_customer_date, o.order_estimated_delivery_date) > 0 THEN 1 ELSE 0 END) AS late_orders,
    ROUND(
        SUM(CASE WHEN DATEDIFF(o.order_delivered_customer_date, o.order_estimated_delivery_date) > 0 THEN 1 ELSE 0 END) * 100.0
        / NULLIF(COUNT(o.order_id), 0),
        2
    ) AS late_delivery_pct,
    ROUND(AVG(DATEDIFF(o.order_delivered_customer_date, o.order_purchase_timestamp)), 1) AS avg_delivery_days,
    ROUND(
        AVG(CASE
            WHEN DATEDIFF(o.order_delivered_customer_date, o.order_estimated_delivery_date) > 0
            THEN DATEDIFF(o.order_delivered_customer_date, o.order_estimated_delivery_date)
        END),
        1
    ) AS avg_days_late_when_delayed
FROM orders AS o
JOIN customers AS cs
    ON o.customer_id = cs.customer_id
WHERE o.order_status = 'delivered'
  AND o.order_delivered_customer_date IS NOT NULL
  AND o.order_estimated_delivery_date IS NOT NULL
  AND o.order_purchase_timestamp IS NOT NULL
GROUP BY cs.customer_state
ORDER BY late_delivery_pct DESC;