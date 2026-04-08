/* MODULE 5 */
/* VIEW */

/* 1. Create a vendor daily sales view */

-- how much has a vendor sold on a particular day?
-- if we never want to write this query again but want it to be updated, write a VIEW

DROP VIEW IF EXISTS vendor_daily_sales;
CREATE VIEW IF NOT EXISTS vendor_daily_sales AS

	SELECT 
	md.market_date
	,market_day
	,market_week
	,market_year
	,vendor_name 
	,SUM(quantity*cost_to_customer_per_qty) as sales
	
	
	FROM market_date_info md
	INNER JOIN customer_purchases cp
		ON md.market_date = cp.market_date
	INNER JOIN vendor v
		ON cp.vendor_id = v.vendor_id
		
	GROUP BY cp.market_date, v.vendor_id;

-- run the indented code to see the output TABLE
-- run the entire thing to create a VIEW
-- then, you can look at the VIEW
-- the view is empty until you ask for it. every time it's called, it is rerunning the query, so it takes a bit longer
-- table data are already saved

SELECT * FROM vendor_daily_sales
	
	

--------------------------------------------------------------------------------------------------------------------------------------------
