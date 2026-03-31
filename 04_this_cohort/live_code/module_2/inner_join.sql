/* MODULE 2 */
/* INNER JOIN */


/* 1. Get product names (from product table) alongside customer_purchases 
 ... use an INNER JOIN to see only products that have been purchased */
 -- with table aliases
 
 
-- without table aliases
SELECT product_name, -- coming from product table 
vendor_id, -- rest of these coming from the customer_purchases table
market_date,
customer_id, 
customer_purchases.product_id, -- product_id exists in multiple tables, need to specify
product.product_id

FROM product
INNER JOIN customer_purchases
	ON customer_purchases.product_id = product.product_id;
-- this looks at the customer_purchases product_id column. every time there's an id
-- look in the product table, product_id column, then joins the product name



/* 2. Using the Query #4 from DISTINCT earlier 
    (Which vendor has sold products to a customer AND which product was it AND to whom was it sold)

    Add customers' first and last names with an INNER JOIN  */

-- using table aliases
SELECT DISTINCT 
vendor_id, -- coming from cp
product_id, 
c.customer_id, -- coming from c
customer_first_name,
customer_last_name
FROM customer_purchases AS cp
INNER JOIN customer AS c
	ON c.customer_id = cp.customer_id
--------------------------------------------------------------------------------------------------------------------------------------------
