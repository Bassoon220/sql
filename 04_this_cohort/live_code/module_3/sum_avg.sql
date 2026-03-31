/* MODULE 3 */
/* SUM & AVG */


/* 1. How much did customers spend each day */
SELECT 
market_date
, customer_id
, SUM(quantity*cost_to_customer_per_qty) as total_spend
FROM customer_purchases
GROUP BY market_date, customer_id;
-- on a particular day, a customer spend some amount

/* 2. How much does each customer spend on average */
SELECT
customer_first_name
, customer_last_name
, ROUND(AVG(quantity*cost_to_customer_per_qty),2) AS avg_spend
FROM customer_purchases AS cp
INNER JOIN customer as c
	ON c.customer_id = cp.customer_id

GROUP BY c.customer_id -- group by customer id, ensure customers are unique in case they have same names
-- group by c.customer_id because it's the primary key
--------------------------------------------------------------------------------------------------------------------------------------------
