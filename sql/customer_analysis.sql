-- PostgreSQL-compatible customer and cohort queries.
WITH customer AS (SELECT customer_id, MAX(customer_name) customer_name, SUM(sales) revenue, SUM(profit) profit,
 COUNT(DISTINCT order_id) frequency, MAX(order_date) last_order, MIN(order_date) first_order
 FROM superstore GROUP BY customer_id)
SELECT *, CURRENT_DATE-last_order AS recency_days, CASE WHEN frequency>=5 THEN 'Frequent' WHEN frequency>=2 THEN 'Repeat' ELSE 'One-time' END AS purchase_segment
FROM customer ORDER BY revenue DESC;

WITH order_level AS (SELECT order_id, customer_id, MIN(order_date) order_date, SUM(sales) order_sales, SUM(profit) order_profit
 FROM superstore GROUP BY order_id, customer_id), first_order AS (SELECT customer_id, date_trunc('month',MIN(order_date)) cohort_month FROM order_level GROUP BY customer_id)
SELECT f.cohort_month, date_trunc('month',o.order_date) activity_month,
 ((EXTRACT(YEAR FROM date_trunc('month',o.order_date))-EXTRACT(YEAR FROM f.cohort_month))*12 +
  EXTRACT(MONTH FROM date_trunc('month',o.order_date))-EXTRACT(MONTH FROM f.cohort_month))::int cohort_index, COUNT(DISTINCT o.customer_id) customers
FROM order_level o JOIN first_order f USING(customer_id) GROUP BY 1,2,3 ORDER BY 1,2;

SELECT region, segment, SUM(sales) revenue FROM superstore GROUP BY ROLLUP(region,segment);
