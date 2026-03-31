/* MODULE 2 */
/* DISTINCT */


/* 1. Compare how many customer_ids are the customer_purchases table, one select with distinct, one without */

-- 4221 rows
SELECT customer_id FROM customer_purchases;
-- outputs 4221 rows. anyone who's bought something

SELECT DISTINCT customer_id FROM customer_purchases;
-- returns 26 rows. who uniquely exists within the customer purchases table 
-- who has bought something?


/* 2. Compare the difference between selecting market_day in market_date_info, with and without distinct:
 what do these difference mean?*/
SELECT market_day
FROM market_date_info;

SELECT DISTINCT market_day
FROM market_date_info;
 -- only 2 rows. market is only open on 2 days

/* 3. Which vendor has sold products to a customer */
SELECT DISTINCT vendor_id
FROM customer_purchases;
-- get one row per vendor. which vendors have sold something to a customer?
-- if no distinct, there would be more rows

/* 4. Which vendor has sold products to a customer ... and which product was it */
SELECT DISTINCT vendor_id, product_id
FROM customer_purchases;
-- now see unique row for a product the vendor sold
-- which product that vendor sold?


/* 5. Which vendor has sold products to a customer 
... and which product was it? 
... AND to whom was it sold*/
SELECT DISTINCT vendor_id, product_id, customer_id
FROM customer_purchases;
-- we see how a vendor has sold a product at least once to a particular customer
-- don't know how many times a customer bought that product 

--------------------------------------------------------------------------------------------------------------------------------------------
