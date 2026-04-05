/* MODULE 4 */
/* Windowed functions: NTILE */


/* 1. Calculate quartile, quntiles, and percentiles from vendor daily sales */

SELECT *
-- NTILE(4) is number of bins. 4 bins is quartile, 5 is quintile, 100 is percentile
, NTILE(4) OVER (PARTITION BY vendor_name ORDER BY sales ASC) AS [quartile]
, NTILE(5) OVER (PARTITION BY vendor_name ORDER BY sales ASC) AS [quintile]
, NTILE(100) OVER (PARTITION BY vendor_name ORDER BY sales ASC) AS [percentile]
-- percentile doesn't work if you don't have 100 days of sales, it goes up to the number of rows (days) 
-- the vendor has been selling (rows in the sales column) 
-- calculating within the partition vendor_name by sales

-- create another table/result set to select /note Ntiles from 
FROM (
-- vendor daily sales 
	SELECT 
	md.market_date
	,market_day
	,market_week
	,market_year
	,vendor_name
	,SUM(quantity*cost_to_customer_per_qty) AS sales

	FROM customer_purchases AS cp
	JOIN market_date_info AS md
		ON cp.market_date = md.market_date
	JOIN vendor AS v
		ON v.vendor_id = cp.vendor_id
		
	GROUP BY cp.market_date, v.vendor_id
) AS x -- it's a good habit to alias the table. also technically don't need AS but maybe also a good habit

--------------------------------------------------------------------------------------------------------------------------------------------
