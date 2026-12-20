WITH state_category_sales AS (
    SELECT
        cs.customer_state AS Customer_State,
        COALESCE(c.product_category_name_english, p.product_category_name, 'Unknown') AS Category_Name,
        COUNT(DISTINCT o.order_id) AS Total_Orders,
        ROUND(SUM(it.price), 2) AS Category_Revenue
    FROM orders AS o
    JOIN customers AS cs
        ON o.customer_id = cs.customer_id
    JOIN order_items AS it
        ON o.order_id = it.order_id
    LEFT JOIN products AS p
        ON it.product_id = p.product_id
    LEFT JOIN category_translation AS c
        ON p.product_category_name = c.product_category_name
    WHERE o.order_status = 'delivered'
    GROUP BY
        cs.customer_state,
        COALESCE(c.product_category_name_english, p.product_category_name, 'Unknown')
),
ranked_categories AS (
    SELECT
        Customer_State,
        Category_Name,
        Total_Orders,
        Category_Revenue,
        DENSE_RANK() OVER (
            PARTITION BY Customer_State
            ORDER BY Category_Revenue DESC
        ) AS Revenue_Rank
    FROM state_category_sales
)
SELECT
    Customer_State,
    Revenue_Rank,
    Category_Name,
    Total_Orders,
    Category_Revenue
FROM ranked_categories
WHERE Revenue_Rank <= 3
ORDER BY Customer_State ASC, Revenue_Rank ASC;