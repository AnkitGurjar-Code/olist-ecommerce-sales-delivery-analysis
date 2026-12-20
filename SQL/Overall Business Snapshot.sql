SELECT 
    COUNT(DISTINCT(o.order_id)) AS Total_Delivered_Orders, 
    ROUND(SUM(op.payment_value),2) AS Total_Revenue,
    ROUND(SUM(op.payment_value)/COUNT(DISTINCT(o.order_id)),2) AS AOV 
FROM orders AS o
JOIN order_payments AS op
ON o.order_id = op.order_id
WHERE o.order_status = 'delivered';