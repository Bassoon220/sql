/* MODULE 2 */
/* LEFT  JOIN */


/* 1. There are products that have been bought
... but are there products that have not been bought? 
Use a LEFT JOIN to find out*/
SELECT DISTINCT
p.product_id
,cp.product_id as [cp.product_id]
,product_name
FROM product as p
LEFT JOIN customer_purchases as cp
	ON p.product_id = cp.product_id;
-- first value, product_id 6 is NULL
-- it's checking if there's a 6 in the customer_purchases table. There isn't, so it's NULL

-- if you don't use DISTINCT, then there's still rows showing that there were products that
-- weren't purchased.



/* 2. Directions of LEFT JOINs matter ...*/
SELECT DISTINCT
p.product_id
,cp.product_id as [cp.product_id]
,product_name
FROM customer_purchases as cp

LEFT JOIN product as p
	ON p.product_id = cp.product_id;

-- now there are never any product_id's which don't exist in the customer_purchases table 


/* 3. As do which values you filter on ... */
SELECT DISTINCT
p.product_id
,cp.product_id as [cp.product_id]
,product_name
FROM product as p
LEFT JOIN customer_purchases as cp
	ON p.product_id = cp.product_id

WHERE cp.product_id BETWEEN 1 AND 6; -- if p.product_id, then there's 6 rows 
-- if cp.product_id, then there's only 5 rows. product_id 6 wasn't purchased, so it never existed in 
-- customer_purchases table (cp)



/* 4. Without using a RIGHT JOIN, make this query return the RIGHT JOIN result set
...**Hint, flip the order of the joins** ...

SELECT *

FROM product_category AS pc
LEFT JOIN product AS p
	ON pc.product_category_id = p.product_category_id
	ORDER by pc.product_category_id; -- outputs 24 rows

...Note how the row count changed from 24 to 23 (see below)
*/	

SELECT *

FROM product_category AS pc
RIGHT JOIN product AS p
	ON pc.product_category_id = p.product_category_id
	ORDER by pc.product_category_id; -- outputs 23 rows
	
-- normally it's better to use left join and then switch the order of the tables
--------------------------------------------------------------------------------------------------------------------------------------------
