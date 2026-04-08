/* MODULE 4 */
/* UNION */

/* 1. Emulate a FULL OUTER JOIN with a UNION */
-- create a table, fictional store
DROP TABLE IF EXISTS temp.store1; 
CREATE TEMP TABLE IF NOT EXISTS temp.store1
(
costume TEXT,
quantity INT
);

INSERT INTO temp.store1
VALUES("tiger",6),
        ("elephant",2),
        ("princess", 4);

-- create another table
DROP TABLE IF EXISTS temp.store2;
CREATE TEMP TABLE IF NOT EXISTS temp.store2
(
costume TEXT,
quantity INT
);

INSERT INTO temp.store2
VALUES("tiger",2),
	("dancer",7),
	("superhero", 5);

	
	
-- now perform the outer join with a UNION

-- STEP 1: select the first table
SELECT s1.costume, s1.quantity AS store1_quantity, s2.quantity AS store2_quantity
FROM store1 AS s1
LEFT JOIN store2 AS s2
		ON s1.costume = s2.costume
		-- whatever's in store 1, check if it's in store 2, then show it

UNION ALL -- STEP 3: now do the UNION ALL. same as outer join, it allows duplications

-- STEP 2: select the second table
SELECT s2.costume, s2.quantity, s2.quantity -- dont need to rename, the names written above are persistent
FROM store2 AS s2
LEFT JOIN store1 AS s1
		ON s1.costume = s2.costume
WHERE s1.costume IS NULL -- this will remove things that were already matched by the first query

-- run select lines, code blocks to see what's going on, how the union combines
-- and what the WHERE statement is doing

--------------------------------------------------------------------------------------------------------------------------------------------
