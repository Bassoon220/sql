/* MODULE 2 */
/* WHERE */

/* 1. Select only customer 1 from the customer table */
SELECT * 
FROM customer
WHERE customer_id = 1;	


/* 2. Differentiate between AND and OR */
SELECT * 
FROM customer
WHERE customer_id = 1
OR customer_id = 2;
-- OR outputs 2 rows, AND outputs 0 rows. cause there's no customers with id 1 AND 2

/* 3. IN */
SELECT * 
FROM customer
WHERE customer_id IN (3,4,5,6);
-- selects a few values of customer_id

/* 4. LIKE */
SELECT * 
FROM product
WHERE product_name LIKE '%pepper%';
-- selects all the peppers


/* 5. Nulls and Blanks*/
SELECT *
FROM product
WHERE product_size IS NULL -- finds NULL value
OR product_size = ''; -- finds blank value, this is two single quotes, not the same as NULL
-- two single quotes is empty string

/* 6. BETWEEN x AND y */
SELECT *
FROM customer
WHERE customer_id BETWEEN 1 AND 20;
-- outputs customer ids

-- dates
SELECT * 
FROM market_date_info
WHERE market_date BETWEEN '2022-10-01' AND '2022-10-31';
-- outputs 8 rows. the 8 days the farmer's market was open in october
-- SQLite date format is always YYYY-MM-DD

--------------------------------------------------------------------------------------------------------------------------------------------
