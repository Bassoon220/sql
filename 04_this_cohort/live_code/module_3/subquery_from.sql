/* MODULE 3 */
/* Subquery FROM */

-- can query the result of a query, can be used in a JOIN/FROM or WHERE

/*1. Simple subquery in a FROM statement, e.g. for inflation
...we could imagine joining this to a more complex query perhaps */

SELECT DISTINCT
product_id
, inflation -- created this in the FROM, querying the result of the query from the FROM
FROM (
				-- inner QUERY
				SELECT product_id, cost_to_customer_per_qty,
				CASE WHEN cost_to_customer_per_qty < 1.00
					THEN cost_to_customer_per_qty*5
					ELSE cost_to_customer_per_qty END as inflation
					
				FROM customer_purchases
);

-- generally don't go beyond 3-5 subqueries.


/* 2. What is the single item that has been bought in the greatest quantity?*/

-- outer QUERY
SELECT
product_name -- coming from product table
, MAX(quantity_purchased) -- coming from subquery

FROM product as p
INNER JOIN (
				-- inner QUERY
				SELECT product_id
				, count(quantity) AS quantity_purchased
				
				FROM customer_purchases
				GROUP BY product_id
) AS x ON p.product_id = x.product_id

