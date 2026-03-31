/* MODULE 2 */
/* SELECT */


/* 1. Select everything in the customer table */
SELECT * FROM customer;
-- DB Browser needs semicolon at the end of a line
-- otherwise if you have multiple commands, there's an error
-- the last command in a file doesn't need semicolon

-- to run the commands, use CMD ENTER or F5
-- to run specific commands, highlight the commands and click Execute SQL (or CMD Enter)
-- the output looks like a table but it's called the "Result set"
-- a representation of what's in the table. nothing is saved in the result set

/* 2. Use sql as a calculator */
SELECT 1 + 1 AS addition, 10*5 AS multiplication, pi() as pi;


/* 3. Add order by and limit clauses */
SELECT *
FROM customer
ORDER BY customer_first_name
LIMIT 10;
-- sort all columns from the customer table by customer_first_name
-- improve readability by typing on separate lines
-- SQL doesn't care about white space or lines

/* 4. Select multiple specific columns */
SELECT customer_first_name, customer_last_name
FROM customer;
-- SQL needs a table to look from, need to specify which table to find columns from 
-- like if you only do SELECT (no FROM) then there's an error

/* 5. Add a static value in a column */
SELECT 2026 AS this_year, 'March' AS this_month, customer_id
FROM customer;
-- need single quotes for string
-- if you only have 2 options
-- SELECT customer_id customer_first_name
-- then there's an invisible AS in between them.
-- the above command will output customer_id column but name it customer_first_name
/*
if you have 
SELECT 10*5 FROM customer;
or
SELECT 'thomas' FROM customer;

Then there will be 26 outputs of 50 or 'thomas' because there's 26 rows in the customer table
*/

--------------------------------------------------------------------------------------------------------------------------------------------
