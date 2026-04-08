/* ASSIGNMENT 2 */
--Please write responses between the QUERY # and END QUERY blocks
/* SECTION 2 */

-- COALESCE
/* 1. Our favourite manager wants a detailed long list of products, but is afraid of tables! 
We tell them, no problem! We can produce a list with all of the appropriate details. 

Using the following syntax you create our super cool and not at all needy manager a list:

SELECT 
product_name || ', ' || product_size|| ' (' || product_qty_type || ')'
FROM product


But wait! The product table has some bad data (a few NULL values). 
Find the NULLs and then using COALESCE, replace the NULL with a blank for the first column with
nulls, and 'unit' for the second column with nulls. 

**HINT**: keep the syntax the same, but edited the correct components with the string. 
The `||` values concatenate the columns into strings. 
Edit the appropriate columns -- you're making two edits -- and the NULL rows will be fixed. 
All the other rows will remain the same. */

--QUERY 1

SELECT 
product_name
, product_size
, product_qty_type
, product_name || ', ' || coalesce(product_size,'') || ' (' || coalesce(product_qty_type,'unit') || ')' as product_list
FROM product


--END QUERY


--Windowed Functions
/* 1. Write a query that selects from the customer_purchases table and numbers each customer’s  
visits to the farmer’s market (labeling each market date with a different number). 
Each customer’s first visit is labeled 1, second visit is labeled 2, etc. 

You can either display all rows in the customer_purchases table, with the counter changing on
each new market date for each customer, or select only the unique market dates per customer 
(without purchase details) and number those visits. 
HINT: One of these approaches uses ROW_NUMBER() and one uses DENSE_RANK(). 
Filter the visits to dates before April 29, 2022. */

--QUERY 2

SELECT 
market_date
, customer_id
, transaction_time
, DENSE_RANK() OVER(PARTITION BY customer_id ORDER BY market_date) as customer_visit_count_by_day

FROM customer_purchases
WHERE market_date <= '2022-04-29'


--END QUERY


/* 2. Reverse the numbering of the query so each customer’s most recent visit is labeled 1, 
then write another query that uses this one as a subquery (or temp table) and filters the results to 
only the customer’s most recent visit.
HINT: Do not use the previous visit dates filter. */
--QUERY 3
SELECT x.*
FROM (
	SELECT 
	market_date
	, customer_id
	, transaction_time
	, DENSE_RANK() OVER(PARTITION BY customer_id ORDER BY market_date DESC) as recent_customer_visit

	FROM customer_purchases
	WHERE market_date <= '2022-04-29'
) as x

WHERE x.recent_customer_visit = 1 


--END QUERY


/* 3. Using a COUNT() window function, include a value along with each row of the 
customer_purchases table that indicates how many different times that customer has purchased that product_id. 

You can make this a running count by including an ORDER BY within the PARTITION BY if desired.
Filter the visits to dates before April 29, 2022. */
--QUERY 4

SELECT
product_id
, customer_id
, COUNT(customer_id) as number_purchased_by_customer
FROM customer_purchases
WHERE market_date <= '2022-04-29'
GROUP BY product_id

--END QUERY


-- String manipulations
/* 1. Some product names in the product table have descriptions like "Jar" or "Organic". 
These are separated from the product name with a hyphen. 
Create a column using SUBSTR (and a couple of other commands) that captures these, but is otherwise NULL. 
Remove any trailing or leading whitespaces. Don't just use a case statement for each product! 

| product_name               | description |
|----------------------------|-------------|
| Habanero Peppers - Organic | Organic     |

Hint: you might need to use INSTR(product_name,'-') to find the hyphens. INSTR will help split the column. */
--QUERY 5


SELECT
product_name
--  INSTR(product_name,'-') as dash_position
-- , substr(product_name, INSTR(product_name,'-')+1) as right_of_dash
, CASE WHEN INSTR(product_name,'-') > 0 -- found a dash
	THEN LTRIM(RTRIM(substr(product_name, INSTR(product_name,'-')+1 )))
	ELSE NULL
	END as description
FROM product

--END QUERY


/* 2. Filter the query to show any product_size value that contain a number with REGEXP. */
--QUERY 6

SELECT
product_name
, product_size
, CASE WHEN INSTR(product_name,'-') > 0 -- found a dash
	THEN LTRIM(RTRIM(substr(product_name, INSTR(product_name,'-')+1 )))
	ELSE NULL
	END as description
FROM product
WHERE product_size REGEXP '\d'
-- https://learn.microsoft.com/en-us/sql/relational-databases/regular-expressions/overview

--END QUERY


-- UNION
/* 1. Using a UNION, write a query that displays the market dates with the highest and lowest total sales.

HINT: There are a possibly a few ways to do this query, but if you're struggling, try the following: 
1) Create a CTE/Temp Table to find sales values grouped dates; 
2) Create another CTE/Temp table with a rank windowed function on the previous query to create 
"best day" and "worst day"; 
3) Query the second temp table twice, once for the best day, once for the worst day, 
with a UNION binding them. */
--QUERY 7

WITH market_total_daily_sales AS (
	SELECT
	market_date
	, SUM(quantity*cost_to_customer_per_qty) AS sales
	FROM customer_purchases AS cp
	GROUP BY market_date -- get sales per market date
)
, daily_sales_ranked AS(
	SELECT
	market_date
	, sales
	,RANK() OVER(ORDER BY sales DESC) as sales_rank
	FROM market_total_daily_sales as x -- orders and ranks descending the sales for each market_date
	-- largest sale date is on top, rank 1
)
SELECT 
market_date
, sales
, sales_rank
FROM daily_sales_ranked
WHERE sales_rank = 1


UNION

SELECT 
market_date
, sales
, sales_rank_inverse
FROM (
	SELECT
	market_date
	, sales
	,RANK() OVER(ORDER BY sales ASC) as sales_rank_inverse
	FROM market_total_daily_sales as x -- orders and ranks ascending the sales for each market_date
	-- lowest sale date is on top, rank 1
)
WHERE sales_rank_inverse = 1

--END QUERY



/* SECTION 3 */

-- Cross Join
/*1. Suppose every vendor in the `vendor_inventory` table had 5 of each of their products to sell to **every** 
customer on record. How much money would each vendor make per product? 
Show this by vendor_name and product name, rather than using the IDs.

HINT: Be sure you select only relevant columns and rows. 
Remember, CROSS JOIN will explode your table rows, so CROSS JOIN should likely be a subquery. 
Think a bit about the row counts: how many distinct vendors, product names are there (x)?
How many customers are there (y). 
Before your final group by you should have the product of those two queries (x*y).  */

--QUERY 8

-- this temp table looks at the vendor_inventory table, finds vendors which have sold products
-- and the names of those products
DROP TABLE IF EXISTS TEMP.vendor_products_sold;
CREATE TEMP TABLE IF NOT EXISTS temp.vendor_products_sold AS

SELECT DISTINCT
v.vendor_name
, p.product_name

, original_price
, original_price*5 as five_sales_price

FROM vendor_inventory as vi
INNER JOIN vendor as v
	ON v.vendor_id = vi.vendor_id
INNER JOIN product as p
	ON p.product_id = vi.product_id;

-- this temp table lists vendor_id's of vendors which have sold something
-- not actually needed for this question, I just wrote it while figuring out the rest
DROP TABLE IF EXISTS TEMP.vendors_with_sales;
CREATE TEMP TABLE IF NOT EXISTS temp.vendors_with_sales AS

SELECT DISTINCT
vendor_id
FROM vendor_inventory;


-- this temp table lists vendors, their products, the original price,
-- the price of 5 products, and is cross joined with the customer TABLE
-- this should have a column which has the amounts each vendor should get
-- if they sold 5 products to each customer

DROP TABLE IF EXISTS TEMP.five_sales_per_customer;
CREATE TEMP TABLE IF NOT EXISTS temp.five_sales_per_customer AS

WITH five_products_sold_table AS(
	SELECT *
	FROM temp.vendor_products_sold
	CROSS JOIN customer
)
SELECT 
vendor_name
, product_name
, original_price
, five_sales_price
, SUM(five_sales_price) as five_per_customer_amount
FROM five_products_sold_table
GROUP BY vendor_name, product_name;


-- now perform the query as asked

SELECT
vendor_name
, SUM(five_per_customer_amount) as amount_if_each_customer_gets_5_of_each_product
FROM temp.five_sales_per_customer
GROUP BY vendor_name

--END QUERY


-- INSERT
/*1.  Create a new table "product_units". 
This table will contain only products where the `product_qty_type = 'unit'`. 
It should use all of the columns from the product table, as well as a new column for the `CURRENT_TIMESTAMP`.  
Name the timestamp column `snapshot_timestamp`. */

--QUERY 9
DROP TABLE IF EXISTS temp.product_units;
CREATE TEMP TABLE IF NOT EXISTS temp.product_units AS

SELECT * 
, DATETIME('now', 'localtime') as snapshot_timestamp
FROM product
WHERE product_qty_type = 'unit';

--END QUERY


/*2. Using `INSERT`, add a new row to the product_units table (with an updated timestamp). 
This can be any product you desire (e.g. add another record for Apple Pie). */

--QUERY 10

SELECT * FROM product_units

INSERT INTO product_units
VALUES(
	100, 'Stracciatella', '30 g', 3, 'unit', DATETIME('now', 'localtime')
)



--END QUERY


-- DELETE
/* 1. Delete the older record for the whatever product you added. 

HINT: If you don't specify a WHERE clause, you are going to have a bad time.*/
--QUERY 11

DELETE FROM product_units
WHERE product_id = 100


--END QUERY


-- UPDATE
/* 1.We want to add the current_quantity to the product_units table. 
First, add a new column, current_quantity to the table using the following syntax.

ALTER TABLE product_units
ADD current_quantity INT;

Then, using UPDATE, change the current_quantity equal to the last quantity value from the vendor_inventory details.

HINT: This one is pretty hard. 
First, determine how to get the "last" quantity per product. 
Second, coalesce null values to 0 (if you don't have null values, figure out how to rearrange your query so you do.) 
Third, SET current_quantity = (...your select statement...), remembering that WHERE can only accommodate one column. 
Finally, make sure you have a WHERE statement to update the right row, 
	you'll need to use product_units.product_id to refer to the correct row within the product_units table. 
When you have all of these components, you can run the update statement. */

--QUERY 12
SELECT * FROM product_units;

ALTER TABLE product_units
ADD current_quantity INT;


-- the last quantity per product... in the vendor_inventory table, 
-- group by vendor and product id, order by date
-- I believe last quantity is the most recent quantity recorded by the vendor
-- sort by rank descending, most recent date first, select the first one

DROP TABLE IF EXISTS temp.last_product_quantity;
CREATE TEMP TABLE IF NOT EXISTS temp.last_product_quantity AS

SELECT x.*
FROM( 
	SELECT *
	, RANK() OVER(PARTITION BY vendor_id, product_id ORDER BY market_date DESC) as test
	FROM vendor_inventory
) as x
WHERE x.test = 1;



-- set the current_quantity in product_units to the quantity in last_product_quantity
-- for matching product ids
-- also, coalesce null values to 0 in the product_units.current_quantity COLUMN

SELECT 
product_id
, quantity
FROM last_product_quantity;

UPDATE product_units
SET current_quantity = (
	SELECT 
	quantity
	FROM last_product_quantity 
	WHERE product_units.product_id = last_product_quantity.product_id
)
, current_quantity = coalesce(current_quantity,0)

SELECT *
FROM product_units

--END QUERY



