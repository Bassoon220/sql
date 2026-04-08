/* MODULE 5 */
/* INSERT UPDATE DELETE */

-- tables can be manipulated, updated. can change what's actually in the table 
-- insert, update, delete are permanent, hard to undo. 
-- make backups first, safer to work on temp tables if working with small, local databases


-- first create a new temp table, duplicate of product 
DROP TABLE IF EXISTS temp.product_expanded;
CREATE TEMP TABLE product_expanded AS
	SELECT * FROM product;
	
--SELECT * FROM product_expanded

/* 1. add a product to the temp table */

-- INSERT
-- add a new product, almonds
INSERT INTO product_expanded
VALUES( -- values have to be relative to the columns, same orders
24, 'Almonds', '1 lb', 3, 'lbs'
)
-- to check that almonds were added, run the SELECT * line above


/* 2. change the product_size for THAT product */

-- UPDATE

UPDATE product_expanded
SET product_size= '1/2 kg', product_qty_type = 'kg' -- update some values. set to NULL if removing parts of a row
WHERE product_id = 24 -- update the column values where the product_id is 24
-- good habit to write the WHERE statement first. you NEED a WHERE statement to specify
-- which rows of the table to update
-- it's important to set a WHERE statement when updating (overwriting) data. you could lose data if cod is not checked properly.

/* 3. delete the newly added product */

SELECT * FROM product_expanded -- run this first. can help determine you're looking at the right rows/values before deleting

-- DELETE
DELETE FROM product_expanded
WHERE product_id = 24
-- if you don't speficy WHERE for DELETE, then all the data in the table is deleted.
-- the table is still there but no data.

-- DELETE removes entire rows.
-- to remove only specific entries, remove parts of a row, use UPDATE, and set to NULL.

-- to remove a column, use
-- ALTER TABLE table DROP COLUMN column
--------------------------------------------------------------------------------------------------------------------------------------------
