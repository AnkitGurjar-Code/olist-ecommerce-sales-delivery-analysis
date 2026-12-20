SELECT 
    op.payment_type AS Payment_Type,
    COUNT(DISTINCT(op.order_id)) AS Unique_Orders,
    ROUND(SUM(op.payment_value), 2) AS Total_Revenue,
    ROUND(SUM(op.payment_value) * 100.0 / SUM(SUM(op.payment_value)) OVER(), 2) AS Revenue_Share_pct
FROM order_payments AS op
JOIN orders AS o
ON op.order_id = o.order_id
WHERE o.order_status = 'delivered'
GROUP BY payment_type
ORDER BY Total_Revenue DESC;
