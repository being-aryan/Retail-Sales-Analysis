/*
===============================================================================
Change Over Time Analysis
===============================================================================
*/

-- Analyse sales performance over time
-- Quick Date Functions
SELECT 
FORMAT(order_date,'yyyy-MMM-dd') as order_date,
SUM(sales_amount) as total_Sales,
COUNT(DISTINCT customer_key) as total_customers,
SUM(quantity) as total_quantity
FROM gold.fact_sales
WHERE order_date IS NOT NULL
GROUP BY FORMAT(order_date,'yyyy-MMM-dd')
ORDER BY FORMAT(order_date,'yyyy-MMM-dd')