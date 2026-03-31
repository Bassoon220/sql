/* MODULE 3 */
/* COUNT */


/* 1. Count the number of products */
SELECT COUNT(product_id) AS num_of_products -- name the column
-- the above line counts the number of rows in product_id, save it as a one row column
FROM product;
-- no GROUP BY because we're looking at the whole table
 
/* 2. How many products per product_qty_type */
SELECT product_qty_type, COUNT(product_id) AS num_of_products
FROM product
GROUP BY product_qty_type;


/* 3. How many products per product_qty_type and per their product_size */
SELECT product_size
, product_qty_type
, COUNT(product_id) AS num_of_products
FROM product
GROUP BY product_size, product_qty_type;


/* COUNT DISTINCT 
    4. How many unique products were bought */
SELECT COUNT(DISTINCT product_id) AS bought_products
FROM customer_purchases;
-- looking at customer purchases table, finding unique instances of each product_id
-- there are 8 unique product id's that have been purchases

-- can check with below code, select distinct product id's and count the number of rows
SELECT DISTINCT product_id
FROM customer_purchases;

--------------------------------------------------------------------------------------------------------------------------------------------
