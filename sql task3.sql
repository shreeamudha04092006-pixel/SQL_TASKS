
-- TASK 3: SELECT, AGGREGATE, STRING AND DATE FUNCTIONS


USE RetailManagementDB;

-- QUESTION 12: CUSTOMERS FROM CHENNAI
SELECT *
FROM Customers
WHERE city = 'Chennai';

-- QUESTION 13: PRODUCTS BETWEEN 500 AND 5000
SELECT *
FROM Products
WHERE price BETWEEN 500 AND 5000;

-- QUESTION 14: TOTAL CUSTOMERS IN EACH CITY
SELECT city, COUNT(*) AS total_customers
FROM Customers
GROUP BY city;

-- QUESTION 15: AVERAGE, MINIMUM AND MAXIMUM PRODUCT PRICE
SELECT AVG(price) AS average_price,
       MIN(price) AS minimum_price,
       MAX(price) AS maximum_price
FROM Products;

-- QUESTION 16: TOTAL REVENUE FROM ORDERS
SELECT SUM(amount) AS total_revenue
FROM Payments;

-- QUESTION 17: CUSTOMER NAMES IN UPPERCASE
SELECT UPPER(name) AS customer_name
FROM Customers;

-- QUESTION 18: EXTRACT YEAR AND MONTH FROM ORDER DATES
SELECT order_id,
       YEAR(order_date) AS order_year,
       MONTH(order_date) AS order_month
FROM Orders;

-- QUESTION 19: DAYS SINCE CUSTOMER REGISTRATION
SELECT name,
       DATEDIFF(CURDATE(), registration_date) AS days_since_registration
FROM Customers;

-- QUESTION 20: CUSTOMERS WHOSE NAMES CONTAIN 'a'
SELECT *
FROM Customers
WHERE name LIKE '%a%';

-- QUESTION 21: TOTAL ORDERS PLACED EACH MONTH
SELECT YEAR(order_date) AS order_year,
       MONTH(order_date) AS order_month,
       COUNT(*) AS total_orders
FROM Orders
GROUP BY YEAR(order_date), MONTH(order_date)
ORDER BY order_year, order_month;

