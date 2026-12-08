-- PostgreSQL-compatible profitability queries.
SELECT product_id, product_name, SUM(sales) sales, SUM(profit) profit,
       SUM(profit)/NULLIF(SUM(sales),0) AS margin, RANK() OVER (ORDER BY SUM(profit) DESC) AS profit_rank,
       DENSE_RANK() OVER (ORDER BY SUM(profit) DESC) AS dense_profit_rank
FROM superstore GROUP BY product_id, product_name ORDER BY profit_rank;

WITH discount_bands AS (SELECT CASE WHEN discount=0 THEN 'No Discount' WHEN discount<=0.1 THEN '1-10%'
 WHEN discount<=0.2 THEN '11-20%' WHEN discount<=0.3 THEN '21-30%' ELSE 'Above 30%' END AS band, sales, profit FROM superstore)
SELECT band, SUM(sales) sales, SUM(profit) profit, SUM(profit/NULLIF(sales,0)) / COUNT(*) AS avg_row_margin
FROM discount_bands GROUP BY band ORDER BY band;

SELECT sub_category, SUM(sales) sales, SUM(profit) profit FROM superstore GROUP BY sub_category HAVING SUM(profit)<0 ORDER BY profit;
