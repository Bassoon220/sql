/* MODULE 5 */
/* CROSS  JOIN */


/* 1. CROSS JOIN sizes with product*/
-- insert small, medium, large size options for each product

-- this code creates a small table of sizes
DROP TABLE IF EXISTS TEMP.sizes;
CREATE TEMP TABLE IF NOT EXISTS TEMP.sizes (size TEXT);

INSERT INTO TEMP.sizes
VALUES('small'),
('medium'),
('large');

SELECT * FROM TEMP.sizes;

-- now perform the cross JOIN

SELECT product_name, product_qty_type, size
FROM product
CROSS JOIN temp.sizes
-- now maybe select only products which are measured in units. small lbs doesn't make sense
-- this will change the number of rows outputted
WHERE product_qty_type = 'unit'

--------------------------------------------------------------------------------------------------------------------------------------------
