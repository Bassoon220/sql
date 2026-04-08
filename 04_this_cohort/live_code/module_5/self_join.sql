/* MODULE 5 */
/* SELF JOIN */


/* 1. Create a self-joining hierarchy */

-- create temp table
DROP TABLE IF EXISTS TEMP.employees;
CREATE TEMP TABLE TEMP.employees 
(
emp_id INT
,emp_name text
,mgr_id INT
);

INSERT INTO TEMP.employees
VALUES(1,'Thomas',3)
,(2,'Niyaz', 4)
,(3,'Rohan', NULL)
,(4, 'Jennie',3);

SELECT * FROM TEMP.employees;


-- now do the self JOIN
SELECT e.emp_name, m.emp_name AS mgr_name -- rename the column so it's possible to understand which is parent and child
FROM temp.employees AS e
LEFT JOIN temp.employees AS m
		ON e.mgr_id = m.emp_id -- need to correctly specify the order, parent-child relationship
		-- this line, you're identifying the heirarchy
		-- align child_id = parent_id aliases