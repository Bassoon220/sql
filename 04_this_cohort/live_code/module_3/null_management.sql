/* MODULE 4 */
/* NULL Management */


/* 1. IFNULL: Missing product_size, missing product_qty_type */ 
SELECT *
FROM product;
-- if you do the above, there's NULLs in the product table

SELECT *

-- replace NULL in product_size column with 'Unknown', in a new column
, IFNULL(product_size, 'Unknown') AS new_product_size

-- replacing a new column
, IFNULL(product_size, product_qty_type) AS silly_replacement

-- IFNULL checks only two values: if the first value is NULL, then return the second value
-- coalesce checks many values and returns the first non-NULL 

/* 2. Coalesce */

-- if the first value is null, then replace the second value, unless that is null, then replace with "missing"
, coalesce(product_size, product_qty_type, 'missing') AS more_replacement


, coalesce(product_qty_type, product_size, 'missing') AS even_more_replacements

FROM product;


/* 3. NULLIF
finding values in the product_size column that are "blank" strings and setting them to NULL if they are blank */

SELECT *

-- if product size is Unknown, return it as NULL
--, IFNULL(product_size, 'Unknown')
-- if product size is blank, two single quotes, then return NULL
--, IFNULL(product_size, '')
-- the above two replaces 'Unknown' and blanks with NULL

-- this line replaces blank and NULL with 'Unknown'
, coalesce(NULLIF(product_size,''), 'Unknown') AS replaced_values

FROM product

/* 4. NULLIF 
filtering which rows are null or blank */

SELECT *
, NULLIF(product_size, '') -- add column to see what's happening
FROM product

WHERE NULLIF(product_size, '') IS NULL

--------------------------------------------------------------------------------------------------------------------------------------------
