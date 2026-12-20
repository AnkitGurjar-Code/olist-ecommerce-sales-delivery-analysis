SELECT 
    cs.customer_state AS Customer_State,
    COUNT(DISTINCT(o.order_id)) AS Total_Orders, 
    ROUND(SUM(op.payment_value),2) AS Total_Revenue,
    ROUND(SUM(op.payment_value)/COUNT(DISTINCT(o.order_id)),2) AS AOV 
FROM customers AS cs
JOIN orders AS o
ON cs.customer_id = o.customer_id
JOIN order_payments AS op
ON o.order_id = op.order_id
WHERE o.order_status = 'delivered'
GROUP BY cs.customer_state
ORDER BY Total_Orders DESC
LIMIT 5;