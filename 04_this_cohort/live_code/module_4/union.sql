/* MODULE 4 */
/* UNION */

/* 1. Find the most and least expensive product by vendor with UNION (and row_number!) */

SELECT
vendor_id
, original_price
, rn_max AS [row_number]

FROM (
		SELECT
		vendor_id
		, product_id
		, original_price
		, ROW_NUMBER() OVER(PARTITION BY vendor_id ORDER BY original_price DESC) AS rn_max
		FROM vendor_inventory
)
WHERE rn_max = 1

UNION -- ALL

SELECT
vendor_id
, original_price
, rn_min AS [row_number]

FROM (
		SELECT
		vendor_id
		, product_id
		, original_price
		, ROW_NUMBER() OVER(PARTITION BY vendor_id ORDER BY original_price ASC) AS rn_min
		-- switch the above from descending to ascending, name it min instead of max
		FROM vendor_inventory
)
WHERE rn_min = 1

-- the above code stacks the min and max rows on top of each other
-- vendor 4, they sell 1 product, it's the same product, there's no min or max
-- can use UNION ALL to show all vendor 4 prices.
-- the default order also changes
--------------------------------------------------------------------------------------------------------------------------------------------
