/* MODULE 3 */
/* MIN & MAX */

-- are like hammers but sometimes hammers are right (?)

/* 1. What is the most expensive product 
...pay attention to how it doesn't handle ties very well
*/
 SELECT MAX(original_price) as most_expensive
 FROM vendor_inventory;
 -- this just tells you the value of the most expensive product, not that useful

 
 SELECT product_name, MAX(original_price) as most_expensive
 FROM vendor_inventory as vi
 INNER JOIN product as p
	ON p.product_id = vi.product_id;
-- this gives the name of the most expensive product, Apple Pie
 
/* 2. Prove that max is working */
 SELECT DISTINCT
 product_name
 , original_price
 FROM vendor_inventory as vi
 INNER JOIN product as p
	ON p.product_id = vi.product_id

ORDER BY original_price DESC;
-- puts Apple Pie over Cherry Pie, although both cost 18
-- unknown reasons, the order things were stored. not alphabetical


/* 3. Find the minimum price per each product_qty_type */
SELECT 
product_name
, product_qty_type
, MIN(original_price)
 FROM vendor_inventory as vi
 INNER JOIN product as p
	ON p.product_id = vi.product_id
GROUP BY product_qty_type;



/* 4. Prove that min is working */
SELECT DISTINCT
product_name
, product_qty_type
--, MIN(original_price)
, original_price
 FROM vendor_inventory as vi
 INNER JOIN product as p
	ON p.product_id = vi.product_id
--GROUP BY product_qty_type

ORDER BY product_qty_type, original_price;


/* 5. Min/max on a string 
... not particularly useful? */
SELECT MAX(product_name)
FROM product;

--------------------------------------------------------------------------------------------------------------------------------------------
