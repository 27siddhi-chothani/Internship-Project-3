--- Project 3: SQL Report – Sales Analysis ----

-- ?? Question: Generate detailed sales reports from a transaction table based on customer, region, and date.

-- What It Does: Extracts monthly and regional sales summarie Calculates revenue, profit, and tax breakdowns

-- Concepts & Skills Learned: DATE functions (MONTH, YEAR, NOW) CASE statements, Nested subqueries, Report formatting with SQL

--?? Goal: To build dynamic reports using SQL analytics.

-- to create  database
CREATE DATABASE Internship;

-- to use database
USE Internship;

-- to create customer and transactions tables

CREATE TABLE Customers(
customer_id INT,
customer_name VARCHAR(50),
region VARCHAR(50)
);

CREATE TABLE Transactions(
transaction_id INT,
customer_id INT,
transaction_date DATE,
product_name VARCHAR(50),
quantity INT,
revenue FLOAT,
profit FLOAT,
tax FLOAT
);

-- to insert this value in this table

INSERT INTO Customers VALUES
(1, 'Amit Sharma', 'West'),
(2, 'Neha Verma', 'South'),
(3, 'Raj Mehta', 'North'),
(4, 'Sneha Patil', 'South'),
(5, 'Arjun Singh', 'East');

INSERT INTO Transactions VALUES
(101, 1, '2024-01-10', 'Laptop', 1, 55000, 12000, 5500),
(102, 2, '2024-01-15', 'Mobile', 2, 40000, 8000, 4000),
(103, 3, '2024-02-05', 'Headphones', 3, 6000, 1500, 600),
(104, 1, '2024-02-20', 'Keyboard', 2, 3000, 700, 300),
(105, 4, '2024-03-01', 'Laptop', 1, 55000, 12000, 5500),
(106, 5, '2024-03-12', 'Mouse', 5, 4000, 1000, 400),
(107, 2, '2024-04-08', 'Mobile', 1, 20000, 4000, 2000),
(108, 3, '2024-04-15', 'Laptop', 1, 55000, 12000, 5500);

-- to solve queries

-- 1. view all transactions
SELECT * FROM  TRANSACTIONS;

-- 2.monthly sales summary
SELECT MONTH(TRANSACTION_DATE) AS MONTH,
YEAR(TRANSACTION_DATE) AS YEAR,
SUM(REVENUE) AS TOTAL_REVENUS,
SUM(PROFIT) AS TOTAL_PROFIT,
SUM(TAX) AS TOTAL_TAX
FROM TRANSACTIONS
GROUP BY MONTH(TRANSACTION_DATE), YEAR(TRANSACTION_DATE);

-- 3. regional sales report
SELECT REGION,
SUM(REVENUE) AS TOTAL_REVENUE,
SUM(PROFIT) AS TOTAL_PROFIT
FROM TRANSACTIONS AS T
INNER JOIN CUSTOMERS AS C
ON T.CUSTOMER_ID = C.CUSTOMER_ID
GROUP BY REGION
ORDER BY TOTAL_REVENUE DESC;

-- 4. customer purchase report
SELECT CUSTOMER_NAME,
COUNT(TRANSACTION_ID) AS TOTAL_ORDER,
SUM(REVENUE) AS TOTAL_REVENUE
FROM TRANSACTIONS AS T
INNER JOIN CUSTOMERS AS C
ON T.CUSTOMER_ID = C.CUSTOMER_ID
GROUP BY CUSTOMER_NAME
ORDER BY TOTAL_REVENUE DESC;

-- 5. profit status using case statemnts
SELECT TRANSACTION_ID,
PRODUCT_NAME,
PROFIT,
CASE
    WHEN PROFIT >= 10000 THEN 'HIGH PROFIT'
    WHEN PROFIT <= 5000 THEN 'MEDIUM PROFIT'
    ELSE 'LOW PROFIT'
END AS PROFIT_STATUS
FROM TRANSACTIONS;

-- 7. products with revenue above avg
SELECT PRODUCT_NAME, REVENUE
FROM TRANSACTIONS 
WHERE REVENUE > (SELECT AVG(REVENUE) FROM TRANSACTIONS);

-- 8. highest revenue transaction
SELECT * FROM TRANSACTIONS
WHERE REVENUE = (SELECT MAX(REVENUE) FROM TRANSACTIONS);

-- 9. tax breakdown report
SELECT PRODUCT_NAME, REVENUE, TAX, (REVENUE - TAX) AS REVENUE_AFTER_TAX
FROM TRANSACTIONS;

-- 10. sales report formatting
SELECT 
CONCAT('CUSTOMER : ' , CUSTOMER_NAME) AS CUSTOMER,
CONCAT('REGION : ' , REGION) AS REGION,
CONCAT('REVENUE : ' , REVENUE) AS REVENUE
FROM TRANSACTIONS AS T
INNER JOIN CUSTOMERS AS C
ON T.CUSTOMER_ID = C.CUSTOMER_ID;