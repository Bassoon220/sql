/* MODULE 5 */
/* DYNAMIC VIEW */

-- views are interesting if they are changing.
-- we imported a new_customer_purchases table using File > Import > Table from csv

DROP VIEW IF EXISTS today_vendor_daily_sales;
CREATE VIEW IF NOT EXISTS todays_vendor_daily_sales AS 

	SELECT 
	md.market_date
	,market_day
	,market_week
	,market_year
	,vendor_name 
	,SUM(quantity*cost_to_customer_per_qty) as sales

	FROM market_date_info as md
	
	INNER JOIN( -- get new data, combine with current data
		SELECT * FROM customer_purchases
		UNION
		SELECT * FROM new_customer_purchases
	) as cp
	ON md.market_date = cp.market_date
	
	INNER JOIN vendor as v
		ON cp.vendor_id = v.vendor_id
	
	WHERE md.market_date = DATE('now', 'localtime') -- use localtime in case the timezone isn't set in local settings
	
	GROUP BY cp.market_date, v.vendor_id
	

-- the above code produces an empty table because the date hasn't been set to the current date in the new_customer_purchases TABLE
-- so you need to update the date, run the below code
UPDATE new_customer_purchases
SET market_date = DATE('now','localtime')
-- except it still doesn't work. why is the above query returning nothing? (the indented code above)
-- need to update market_date_info to include today (see steps way at the bottom of this file)
-- perform the updates in another file, update_statements_for_view
-- then come back to this file, and the above query will return rows for today 


/* spoilers below */

















-- THIS ONLY WORKS IF YOU HAVE DONE THE PROPER STEPS FOR IMPORTING 
-- 0) import the new_customer_purchases table from csv
-- 1) update new_customer_purchases to today
-- 2) add the union 
-- 3) add the where statement
-- 4) update the market_date_info to include today





--------------------------------------------------------------------------------------------------------------------------------------------
