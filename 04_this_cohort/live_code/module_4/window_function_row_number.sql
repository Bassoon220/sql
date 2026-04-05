/* MODULE 4 */
/* Windowed functions: row_number */


/* 1. What product is the highest price per vendor */

-- outer QUERY

SELECT x.* -- select all columns from a table

FROM
-- inner QUERY
(
		SELECT
		vendor_id
		, product_id
		, original_price
		, market_date
		-- for each vendor, do something (order by original price, put rank in new column)
		, ROW_NUMBER() OVER(PARTITION BY vendor_id ORDER BY original_price DESC) AS price_rank
		
		-- if we add product_id we could track price changes over time
		, ROW_NUMBER() OVER(PARTITION BY vendor_id, product_id ORDER BY original_price DESC) AS price_rank_time
		FROM vendor_inventory
) AS x

INNER JOIN product AS p
		ON x.product_id = p.product_id

WHERE x.price_rank = 1


/* See how this varies from using max due to the group by 
SELECT vendor_id,
--product_id,
MAX(original_price)

FROM vendor_inventory
GROUP BY vendor_id--,product_id

*/



--------------------------------------------------------------------------------------------------------------------------------------------
