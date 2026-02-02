-- 1. Total number of customers
-- Count distinct customer_id
WITH dedup AS (
    SELECT 
*,
ROW_NUMBER() OVER(PARTITION BY  first_name,second_name,reg_date,city,age) _row_number
FROM da.customers
)
SELECT
count(*)
FROM dedup
where _row_number = 1


-- 2. Total deposits (sum of deposit transactions only)
-- Sum amount where type = 'deposit'
SELECT
SUM(amount)
FROM da.transactions
WHERE type = 'deposit';

-- 3. Number of customers by city (bar chart)
-- Count customer_id Group by city
WITH dedup AS (
    SELECT 
*,
ROW_NUMBER() OVER(PARTITION BY  first_name,second_name,reg_date,city,age) _row_number
FROM da.customers
)
SELECT
city,
count(*)
FROM dedup
where _row_number = 1
GROUP BY city;

-- 4. Monthly registration trend (line chart)
-- Count customer_id group by registration date (month)
SELECT
    DATE_TRUNC('month',reg_date)  AS month,
    COUNT(DISTINCT customer_id) AS customer_count
FROM da.customers
GROUP BY DATE_TRUNC('month',reg_date)  
ORDER BY month DESC;


WITH dedup AS (
    SELECT 
*,
ROW_NUMBER() OVER(PARTITION BY  first_name,second_name,reg_date,city,age) _row_number
FROM da.customers
)
SELECT
CONCAT(extract(year FROM reg_date),'-',extract(month FROM reg_date))  AS month,
count(*)
FROM dedup
where _row_number = 1
GROUP BY CONCAT(extract(year FROM reg_date),'-',extract(month FROM reg_date))



