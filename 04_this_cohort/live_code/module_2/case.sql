/* MODULE 2 */
/* CASE */


SELECT * 
/* 1. Add a CASE statement declaring which days vendors should come */
, -- need this comma, selecting/adding a new column
CASE WHEN vendor_type = 'Fresh Focused' THEN 'Wednesday'
	WHEN vendor_type = 'Eggs & Meats' THEN 'Thursday'
	ELSE 'Saturday'
	END as day_of_specialty
-- the above creates a enw column based on some logic we introduced

-- FROM vendor 

/* 2. Add another CASE statement for Pie Day */
, -- adding new column for pie day
CASE WHEN vendor_name = "Annie's Pies" -- can use double quotes if the name has a single quote
	THEN 'Annie is the best'
	END as pie_day
-- adds a column pi_day
-- if vendor_name is Annie's Pies, then the column pi_day says Annie is the best
-- everything else not specified is NULL

-- FROM vendor

/* 3. Add another CASE statement with an ELSE clause to handle rows evaluating to False */
, CASE WHEN vendor_name LIKE '%pie%'
	THEN 'Wednesday'
	ELSE 'Friday'
	END as another_pie_day

FROM vendor;

/* 4. Experiment with selecting a different column instead of just a string value */

SELECT * 
, CASE WHEN cost_to_customer_per_qty < 1.00
	THEN cost_to_customer_per_qty * 5 -- if it costs less than a dollar, make it 5x as expensive
	ELSE cost_to_customer_per_qty -- if not, keep it the same
	END as inflation
	
FROM customer_purchases;




--------------------------------------------------------------------------------------------------------------------------------------------
