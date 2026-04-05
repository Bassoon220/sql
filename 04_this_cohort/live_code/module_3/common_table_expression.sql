/* MODULE 3 */
/* Common Table Expression (CTE) */


/* 1. Calculate sales per vendor per day */
-- call WITH once at the start
WITH vendor_daily_sales AS (
		SELECT
		md.market_date
		, market_day
		, market_week
		, market_year
		, vendor_name
		, SUM(quantity*cost_to_customer_per_qty) AS sales
		
		FROM customer_purchases AS cp
		INNER JOIN market_date_info AS md
				ON cp.market_date = md.market_date
		INNER JOIN vendor as v
				ON v.vendor_id = cp.vendor_id
		
		GROUP BY md.market_date, v.vendor_id	
)

-- if you wanted to add another CTE, start with a comma
, another_cte AS
(
SELECT * FROM product
)

/* ... re-aggregate the daily sales for each WEEK instead now  */
SELECT 
market_year
, market_week
, vendor_name
, SUM(sales) AS weekly_sales


FROM vendor_daily_sales

GROUP BY market_year, market_week, vendor_name

--------------------------------------------------------------------------------------------------------------------------------------------
