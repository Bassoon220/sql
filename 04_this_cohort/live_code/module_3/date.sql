/* MODULE 3 */
/* Date functions */


/* 1. now */
SELECT DISTINCT
DATE('now') AS [now]
, DATETIME('now') AS [also_now]

/* 2. strftime */
, strftime('%Y/%m', 'now') AS year_month
, strftime('%Y-%m-%d', 'now', '+50 days') AS the_future -- add a modifier
, market_date
, strftime('%m-%d-%Y', market_date, '+50 days', '-1 year') AS the_past

FROM market_date_info;


/* 3. adding dates, e.g. last date of the month */
SELECT DISTINCT
market_date
, DATE(market_date, 'start of month', '-1 day') AS end_of_prev_month
, DATE(market_date, 'start of month') AS start_of_month
FROM market_date_info;
-- can maybe use this to build buckets? control dates
-- the system knows about leap years, how time relates, you can just tell it -1 day


/* 4. difference between dates, 
 a. number of days between now and each market_date
 b. number of YEARS between now and market_date
 c. number of HOURS bewtween now and market_date
 */
 
 SELECT market_date
 -- julianday is a continuous date measurement.
, julianday('now') - julianday(market_date) AS dates_between_market_date -- a
, (julianday('now') - julianday(market_date)) / 365.25 AS years_between_market_date -- b
, (julianday('now') - julianday(market_date)) * 24 AS hours_between_market_date -- c
 
 FROM market_date_info
