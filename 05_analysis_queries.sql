USE ecommerce_db;

-- Q1: Headline KPIs
SELECT ROUND(SUM(revenue),0) AS total_revenue, ROUND(SUM(profit),0) AS total_profit,
       ROUND(100.0*SUM(profit)/SUM(revenue),1) AS profit_margin_pct,
       COUNT(DISTINCT order_id) AS orders, COUNT(DISTINCT customer_id) AS customers,
       ROUND(SUM(revenue)/COUNT(DISTINCT order_id),0) AS avg_order_value
FROM v_sales_fact;

-- Q2: Revenue and profit by category
SELECT category, ROUND(SUM(revenue),0) AS revenue, ROUND(SUM(profit),0) AS profit,
       ROUND(100.0*SUM(profit)/SUM(revenue),1) AS margin_pct
FROM v_sales_fact GROUP BY category ORDER BY profit DESC;

-- Q3: Lowest-margin sub-categories
SELECT category, sub_category, ROUND(SUM(revenue),0) AS revenue, ROUND(SUM(profit),0) AS profit,
       ROUND(100.0*SUM(profit)/SUM(revenue),1) AS margin_pct
FROM v_sales_fact GROUP BY category, sub_category ORDER BY margin_pct LIMIT 5;

-- Q4: Top 10 products by profit
SELECT product_name, category, ROUND(SUM(profit),0) AS profit, SUM(quantity) AS units_sold
FROM v_sales_fact GROUP BY product_id, product_name, category ORDER BY profit DESC LIMIT 10;

-- Q5: Monthly revenue with month-over-month growth (CTE + LAG window function)
WITH monthly AS (
    SELECT DATE_FORMAT(order_date, '%Y-%m') AS order_month, SUM(revenue) AS revenue
    FROM v_sales_fact GROUP BY DATE_FORMAT(order_date, '%Y-%m')
)
SELECT order_month, ROUND(revenue,0) AS revenue,
       ROUND(100.0*(revenue - LAG(revenue) OVER (ORDER BY order_month)) / LAG(revenue) OVER (ORDER BY order_month),1) AS mom_growth_pct
FROM monthly ORDER BY order_month;

-- Q6: Running (cumulative) revenue by month
WITH monthly AS (
    SELECT DATE_FORMAT(order_date, '%Y-%m') AS order_month, SUM(revenue) AS revenue
    FROM v_sales_fact GROUP BY DATE_FORMAT(order_date, '%Y-%m')
)
SELECT order_month, ROUND(revenue,0) AS revenue,
       ROUND(SUM(revenue) OVER (ORDER BY order_month),0) AS cumulative_revenue
FROM monthly ORDER BY order_month;

-- Q7: Revenue by state, ranked
SELECT state, ROUND(SUM(revenue),0) AS revenue, ROUND(SUM(profit),0) AS profit,
       RANK() OVER (ORDER BY SUM(revenue) DESC) AS revenue_rank
FROM v_sales_fact GROUP BY state ORDER BY revenue_rank;

-- Q8: Top 3 products in each category (RANK partitioned)
WITH ranked AS (
    SELECT category, product_name, SUM(profit) AS profit,
           RANK() OVER (PARTITION BY category ORDER BY SUM(profit) DESC) AS rnk
    FROM v_sales_fact GROUP BY category, product_name
)
SELECT category, product_name, ROUND(profit,0) AS profit, rnk FROM ranked WHERE rnk <= 3 ORDER BY category, rnk;

-- Q9: Does discounting hurt profit? Margin by discount band
SELECT CASE WHEN discount = 0 THEN '0%' WHEN discount <= 0.10 THEN '1-10%'
            WHEN discount <= 0.20 THEN '11-20%' ELSE '21%+' END AS discount_band,
       COUNT(*) AS order_lines, ROUND(SUM(revenue),0) AS revenue,
       ROUND(100.0*SUM(profit)/SUM(revenue),1) AS margin_pct
FROM v_sales_fact
GROUP BY CASE WHEN discount = 0 THEN '0%' WHEN discount <= 0.10 THEN '1-10%'
              WHEN discount <= 0.20 THEN '11-20%' ELSE '21%+' END
ORDER BY margin_pct DESC;

-- Q10: Customer value tiers (total spend) using NTILE
WITH cust AS (
    SELECT customer_id, SUM(revenue) AS spend FROM v_sales_fact GROUP BY customer_id
), tiered AS (
    SELECT customer_id, spend, NTILE(4) OVER (ORDER BY spend DESC) AS quartile FROM cust
)
SELECT CASE quartile WHEN 1 THEN 'Top 25%' WHEN 2 THEN 'Upper-mid' WHEN 3 THEN 'Lower-mid' ELSE 'Bottom 25%' END AS tier,
       COUNT(*) AS customers, ROUND(SUM(spend),0) AS revenue
FROM tiered GROUP BY quartile ORDER BY quartile;

-- Q11: Repeat-customer rate
WITH c AS (SELECT customer_id, COUNT(DISTINCT order_id) AS n FROM v_sales_fact GROUP BY customer_id)
SELECT ROUND(100.0*SUM(CASE WHEN n >= 2 THEN 1 ELSE 0 END)/COUNT(*),1) AS repeat_customer_pct FROM c;

-- Q12: Return rate by category
SELECT p.category,
       ROUND(100.0*SUM(CASE WHEN o.status='Returned' THEN 1 ELSE 0 END)/COUNT(*),1) AS return_rate_pct
FROM order_items oi JOIN orders o ON o.order_id=oi.order_id JOIN products p ON p.product_id=oi.product_id
WHERE o.status <> 'Cancelled' GROUP BY p.category ORDER BY return_rate_pct DESC;

-- Q13: Average days to ship by ship mode
SELECT ship_mode, ROUND(AVG(DATEDIFF(ship_date, order_date)),1) AS avg_days_to_ship
FROM orders WHERE status <> 'Cancelled' GROUP BY ship_mode ORDER BY avg_days_to_ship;

-- Q14: Loss-making order lines by category (sold below cost after discount)
SELECT category, COUNT(*) AS loss_lines, ROUND(SUM(profit),0) AS total_loss
FROM v_sales_fact WHERE profit < 0 GROUP BY category ORDER BY total_loss;
