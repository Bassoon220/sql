/* MODULE 3 */
/* Subquery WHERE */


/* 1. How much did each customer spend at each vendor for each day at the market WHEN IT RAINS */
-- this is in the slides

-- below is the basic operation, no filters
SELECT market_date
, customer_id
, vendor_id
, SUM(quantity*cost_to_customer_per_qty) as total_spent

FROM customer_purchases

GROUP BY market_date, vendor_id, customer_id;

-- add filters now

SELECT 
market_date
, customer_id
, vendor_id
, SUM(quantity*cost_to_customer_per_qty) as total_spent

FROM customer_purchases

-- filter by market_rain_flag, what date was it raining?
WHERE market_date IN(
				-- these are the dates that were raining
				SELECT market_date
				FROM market_date_info
				WHERE market_rain_flag = 1
				-- now, only the market dates that had rain are present
				-- and the summation will only be done on those dates
)
GROUP BY market_date, vendor_id, customer_id;




/* 2. What is the name of the vendor who sells pie */

-- show pies
SELECT *
FROM product
WHERE product_name LIKE '%pie%'

-- now add filters
SELECT DISTINCT vendor_name
FROM customer_purchases AS cp -- need this in the middle to go from vendor purchases to product id
INNER JOIN vendor as v
	ON cp.vendor_id = v.vendor_id
	
WHERE product_id IN(
		SELECT product_id
		FROM product
		WHERE product_name LIKE '%pie%'
)

--------------------------------------------------------------------------------------------------------------------------------------------
