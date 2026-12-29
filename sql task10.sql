
-- TASK 10: INTEGRATED BUSINESS ANALYSIS


USE RetailManagementDB;

-- QUESTION 56: TOP FIVE CUSTOMERS BASED ON TOTAL SPENDING

SELECT Customers.name,
       SUM(Order_Items.quantity * Order_Items.unit_price) AS total_spending
FROM Customers
INNER JOIN Orders
ON Customers.customer_id = Orders.customer_id
INNER JOIN Order_Items
ON Orders.order_id = Order_Items.order_id
GROUP BY Customers.customer_id, Customers.name
ORDER BY total_spending DESC
LIMIT 5;


-- QUESTION 57: CATEGORY THAT GENERATES HIGHEST REVENUE

SELECT Products.category,
       SUM(Order_Items.quantity * Order_Items.unit_price) AS total_revenue
FROM Products
INNER JOIN Order_Items
ON Products.product_id = Order_Items.product_id
GROUP BY Products.category
ORDER BY total_revenue DESC
LIMIT 1;


-- QUESTION 58: LOW STOCK PRODUCTS WITH HIGH SALES

WITH ProductSales AS
(
    SELECT product_id, SUM(quantity) AS total_sales
    FROM Order_Items
    GROUP BY product_id
)
SELECT Products.product_name,
       Products.stock,
       ProductSales.total_sales
FROM Products
INNER JOIN ProductSales
ON Products.product_id = ProductSales.product_id
WHERE Products.stock < 10
AND ProductSales.total_sales >
(
    SELECT AVG(total_sales)
    FROM ProductSales
);


-- QUESTION 59: EMPLOYEES IN ABOVE-AVERAGE SALARY DEPARTMENTS

SELECT employee_name, department, salary
FROM Employees
WHERE department IN
(
    SELECT department
    FROM Employees
    GROUP BY department
    HAVING AVG(salary) >
    (
        SELECT AVG(salary)
        FROM Employees
    )
);


-- QUESTION 60: CUSTOMERS WITHOUT PURCHASE IN LAST 90 DAYS

SELECT Customers.customer_id, Customers.name
FROM Customers
WHERE NOT EXISTS
(
    SELECT 1
    FROM Orders
    WHERE Orders.customer_id = Customers.customer_id
    AND Orders.order_date >= DATE_SUB(CURDATE(), INTERVAL 90 DAY)
);


-- QUESTION 61: MONTH WITH HIGHEST REVENUE

SELECT YEAR(payment_date) AS order_year,
       MONTH(payment_date) AS order_month,
       SUM(amount) AS total_revenue
FROM Payments
GROUP BY YEAR(payment_date), MONTH(payment_date)
ORDER BY total_revenue DESC
LIMIT 1;


-- QUESTION 62: SECOND-HIGHEST REVENUE-GENERATING PRODUCT

WITH ProductRevenue AS
(
    SELECT Products.product_id,
           Products.product_name,
           SUM(Order_Items.quantity * Order_Items.unit_price) AS total_revenue
    FROM Products
    INNER JOIN Order_Items
    ON Products.product_id = Order_Items.product_id
    GROUP BY Products.product_id, Products.product_name
),
ProductRank AS
(
    SELECT product_name, total_revenue,
           DENSE_RANK() OVER(
               ORDER BY total_revenue DESC
           ) AS revenue_rank
    FROM ProductRevenue
)
SELECT product_name, total_revenue
FROM ProductRank
WHERE revenue_rank = 2;


-- QUESTION 63: CUSTOMER PURCHASE REPORT USING JOINS, CTEs AND WINDOW FUNCTIONS

WITH CustomerPurchase AS
(
    SELECT Customers.customer_id,
           Customers.name,
           COUNT(DISTINCT Orders.order_id) AS total_orders,
           COALESCE(
               SUM(Order_Items.quantity * Order_Items.unit_price), 0
           ) AS total_purchase
    FROM Customers
    LEFT JOIN Orders
    ON Customers.customer_id = Orders.customer_id
    LEFT JOIN Order_Items
    ON Orders.order_id = Order_Items.order_id
    GROUP BY Customers.customer_id, Customers.name
)
SELECT name,
       total_orders,
       total_purchase,
       RANK() OVER(
           ORDER BY total_purchase DESC
       ) AS purchase_rank
FROM CustomerPurchase
ORDER BY purchase_rank;


