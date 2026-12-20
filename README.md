# Olist E-Commerce Sales & Delivery Analysis

End-to-end data analytics project built using **MySQL** and **Power BI** on the Brazilian E-Commerce (Olist) dataset (7 relational tables) to analyze sales trends, delivery performance, customer retention, and review ratings.

## Dashboard Preview
![Olist Power BI Dashboard](https://drive.google.com/file/d/1Bw26UXFHl36NI7TsB7tVSdysAxs_ViiT/view?usp=sharing)

## Key Metrics
- **Delivered Orders:** 96,478
- **Delivered Revenue:** 15.42M
- **Overall Late Delivery Rate:** 8.11%

## Tools & Skills Used
- **Database & SQL:** MySQL (CTEs, Joins, Window Functions, Aggregations, `DATEDIFF`, `CASE WHEN`, `NULLIF`)
- **BI & Visualization:** Power BI Desktop, Power Query, Star Schema / Relational Modeling, DAX Measures & Calculated Columns

## Key Insights
- **Monthly Revenue Trend:** Revenue scaled steadily from late 2016 through 2018, peaking around late 2017.
- **Top Categories by Sales:** Revenue is concentrated in the top 10 product categories led by health/beauty, watches/gifts, and bed/bath/table.
- **Delivery Delays by State:** Certain states experience significantly higher late delivery percentages compared to the **8.11%** overall average.
- **Impact on Reviews:** Late deliveries show a sharp drop in average customer review scores compared to on-time/early orders.

## Repository Structure
- `SQL` — All 11 business queries (revenue, MoM growth, state delays, repeat buyers, category ratings)
- `Olist E-Commerce Sales & Delivery Dashboard.pbix` — Interactive Power BI dashboard connected to MySQL
- `Dashboard Screenshot/dashboard_screenshot.png` — Exported snapshot of the final report page
