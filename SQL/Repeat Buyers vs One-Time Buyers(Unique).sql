WITH order_revenue AS (
    SELECT
        order_id,
        SUM(payment_value) AS order_total
    FROM order_payments
    GROUP BY order_id
),
customer_orders AS (
    SELECT
        cs.customer_unique_id,
        COUNT(DISTINCT o.order_id) AS order_count,
        SUM(r.order_total) AS lifetime_value
    FROM orders AS o
    JOIN customers AS cs
        ON o.customer_id = cs.customer_id
    JOIN order_revenue AS r
        ON o.order_id = r.order_id
    WHERE o.order_status = 'delivered'
    GROUP BY cs.customer_unique_id
),
buyer_segments AS (
    SELECT
        customer_unique_id,
        lifetime_value,
        CASE WHEN order_count > 1 THEN 'Repeat Buyer' ELSE 'One-Time Buyer' END AS customer_type
    FROM customer_orders
)
SELECT
    customer_type,
    COUNT(customer_unique_id) AS total_customers,
    ROUND(COUNT(customer_unique_id) * 100.0 / SUM(COUNT(customer_unique_id)) OVER (), 2) AS customer_share_pct,
    ROUND(SUM(lifetime_value), 2) AS total_revenue,
    ROUND(SUM(lifetime_value) * 100.0 / SUM(SUM(lifetime_value)) OVER (), 2) AS revenue_share_pct
FROM buyer_segments
GROUP BY customer_type;