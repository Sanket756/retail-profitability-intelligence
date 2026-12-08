-- PostgreSQL-compatible analysis queries. Load the processed CSV into public.superstore first.
SELECT category, SUM(sales) AS sales, SUM(profit) AS profit, COUNT(DISTINCT order_id) AS orders
FROM superstore GROUP BY category ORDER BY sales DESC;

WITH monthly AS (SELECT date_trunc('month', order_date)::date AS month, SUM(sales) sales, SUM(profit) profit FROM superstore GROUP BY 1)
SELECT month, sales, profit, LAG(sales) OVER (ORDER BY month) AS prior_month_sales,
       100.0*(sales-LAG(sales) OVER (ORDER BY month))/NULLIF(LAG(sales) OVER (ORDER BY month),0) AS sales_change_pct,
       LEAD(sales) OVER (ORDER BY month) AS next_month_sales FROM monthly ORDER BY month;

SELECT region, SUM(sales) sales, SUM(profit) profit, SUM(profit)/NULLIF(SUM(sales),0) AS margin
FROM superstore WHERE order_date >= DATE '2017-01-01' GROUP BY region ORDER BY profit DESC;
