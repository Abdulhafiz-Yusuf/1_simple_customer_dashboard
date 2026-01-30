SELECT DISTINCT 
COUNT(*)
FROM da.customers;

SELECT
SUM(amount)
FROM da.transactions
WHERE type = 'deposit';

SELECT
city,
COUNT(DISTINCT customer_id)
FROM da.customers
GROUP BY city;


SELECT
    CONCAT(extract(year FROM reg_date),'-',extract(month FROM reg_date))  AS month,
    COUNT(DISTINCT customer_id) AS customer_count
FROM da.customers
GROUP BY CONCAT(extract(year FROM reg_date),'-',extract(month FROM reg_date))
ORDER BY month DESC;


