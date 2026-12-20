WITH oth AS 
    (SELECT 
        DATE_FORMAT(o.order_purchase_timestamp, '%Y-%m') AS Order_Month,
        COUNT(DISTINCT(o.order_id)) AS Total_Delivered_Orders, 
        ROUND(SUM(op.payment_value),2) AS Total_Revenue
    FROM orders AS o
    JOIN order_payments AS op
    ON o.order_id = op.order_id
    WHERE o.order_status = 'delivered'
    GROUP BY Order_Month)
SELECT 
    *, 
    LAG(Total_Revenue) OVER(ORDER BY Order_Month) AS Prev_Month_Revenue,
    ROUND((oth.Total_Revenue - LAG(Total_Revenue) OVER(ORDER BY Order_Month))
    *100 / (LAG(Total_Revenue) OVER(ORDER BY Order_Month)),2) AS MoM_Growth_Pct
FROM oth
ORDER BY Order_Month ASC;