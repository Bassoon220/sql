/* MODULE 3 */
/* Temp Tables */


/* 1. Put our inflation query into a temp table, e.g. as temp.new_vendor_inventory*/

/* some structural code */
/* ...heads up, sometimes this query can be finnicky -- it's good to try highlighting different sections to help it succeed...*/

-- if a table named new_vendor_inventory exists, delete it, otherwise do NOTHING
DROP TABLE IF EXISTS temp.new_vendor_inventory;

-- then, make the table, create the temp table AS ... 
CREATE TABLE temp.new_vendor_inventory AS

-- definition of the table
SELECT *
, original_price*5 AS inflation
FROM vendor_inventory;

-- if you run the above, there's no output but there should be a new temporary table in DB Schema (bottom right window)
-- this duplicates the vendor_inventory table with a new column for inflation



/* 2. put the previous table into another temp table, e.g. as temp.new_new_vendor_inventory  */

DROP TABLE IF EXISTS temp.new_new_vendor_inventory;

CREATE TABLE temp.new_new_vendor_inventory AS

SELECT *
, inflation*2 AS super_inflation
FROM temp.new_vendor_inventory;
-- taking what was built above, put in a new_new_vendor_inventory

--------------------------------------------------------------------------------------------------------------------------------------------
