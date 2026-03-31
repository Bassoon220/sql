/* MODULE 3 */
/* HAVING */


/* 1. How much did a customer spend on each day?
Filter to customer_id between 1 and 5 and total_cost > 50 
... What order of execution occurs?*/
 
SELECT
market_date
, customer_id
, SUM(quantity*cost_to_customer_per_qty) as total_spend

FROM customer_purchases

GROUP BY market_date, customer_id;
-- the above code is without filters, basic operation
-- outputs how much each customer spent on a particular day


SELECT
market_date
, customer_id
, SUM(quantity*cost_to_customer_per_qty) as total_spend

FROM customer_purchases
WHERE customer_id BETWEEN 1 AND 5 -- filter customer id
-- cannot add a second filter with AND here, like:
--AND total_spend > 50
-- because the total_spend column doesn't exist yet until after the GROUP BY line
GROUP BY market_date, customer_id
HAVING total_spend > 50; -- add second filter
-- HAVING should only work on the aggregated columns
-- use HAVING for aggregated columns
-- put the normal columns in the WHERE



/* 2. How many products were bought?
Filter to number of purchases between 300 and 500  */

SELECT 
count(product_id) as num_of_prod
, product_id
FROM customer_purchases
GROUP BY product_id
HAVING count(product_id) BETWEEN 300 AND 500; -- the same as putting "num_of_prod" but not all versions accept this
-- comment out the above HAVING line to view all products and the number of sales
--------------------------------------------------------------------------------------------------------------------------------------------
