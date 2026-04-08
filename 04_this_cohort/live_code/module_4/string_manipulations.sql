/* MODULE 4 */
/* String Manipulations */


/* 1. ltrim, rtrim, trim*/
-- remove leading and trailing white spaces from strings

SELECT
LTRIM('             Robert Lu             ') AS [ltrim] -- use square brackets cause the col name is the command
, RTRIM('             Robert Lu             ') AS [rtrim]
, TRIM('             Robert Lu             ') AS [trim]
, LTRIM(RTRIM('             Robert Lu             ')) AS [both]


/* 2. replace*/
, REPLACE('Robert Lu', ' ', ' Jiabo ') AS full_name
, REPLACE('Robert Lu', 'e', 'a') AS e_to_a;


SELECT customer_first_name
, REPLACE(customer_first_name, 'a', 'e') AS cust_a_to_e
, REPLACE(customer_first_name, 'a',  customer_last_name) AS chaos
FROM customer

/* 3. upper, lower*/

SELECT customer_first_name
, UPPER(customer_first_name) AS [upper]
, LOWER(customer_first_name) AS [lower]


/* 4. concat with || */

, customer_first_name || ' ' || customer_last_name AS customer_name
, LOWER(customer_first_name) || ' ' || UPPER(customer_last_name) || ' ' || customer_postal_code AS customer_details
FROM customer

/* 5. substr */

SELECT DISTINCT
customer_last_name
-- index of string chars starts at 1
, substr(customer_last_name, 4) AS [4] -- any length from the 4th character inclusive
, substr(customer_last_name,4,2) AS [4,2] -- length of 2 from the 4th character
, substr(customer_last_name,-5,4) AS [count_right] -- counting from the right

FROM customer

/* 6. length */

SELECT 
customer_last_name
,length(customer_last_name) as len
FROM customer


/* 7. unicode, char */

SELECT

'THOMAS

ROSENTHAL' as bad_space_name

, REPLACE('THOMAS

ROSENTHAL', (char(10)),' ') as better_linebreak -- remove all instances of the linebreak from the string
-- char 10, ASCII code for a line break, replace a linebreak with a space


/* 8. REGEXP in a WHERE statement */

SELECT * 
FROM customer
WHERE customer_last_name REGEXP '(a)$' -- filter to customer last names ending in a

--------------------------------------------------------------------------------------------------------------------------------------------
