
-- TASK 7: VIEWS

USE RetailManagementDB;

-- QUESTION 42: CREATE CUSTOMER ORDER SUMMARY VIEW

CREATE OR REPLACE VIEW Customer_Order_Summary AS
SELECT Customers.name,
       COUNT(DISTINCT Orders.order_id) AS total_orders,
       COALESCE(SUM(Order_Items.quantity * Order_Items.unit_price), 0)
       AS total_purchase_amount
FROM Customers
LEFT JOIN Orders
ON Customers.customer_id = Orders.customer_id
LEFT JOIN Order_Items
ON Orders.order_id = Order_Items.order_id
GROUP BY Customers.customer_id, Customers.name;

SELECT * FROM Customer_Order_Summary;


-- QUESTION 43: CREATE PRODUCT STOCK STATUS VIEW

CREATE OR REPLACE VIEW Product_Stock_Status AS
SELECT product_id, product_name, category, stock,
       CASE
           WHEN stock < 10 THEN 'Low Stock'
           ELSE 'Available'
       END AS stock_status
FROM Products;

SELECT * FROM Product_Stock_Status;


-- QUESTION 44: CREATE MONTHLY REVENUE VIEW

CREATE OR REPLACE VIEW Monthly_Revenue AS
SELECT YEAR(payment_date) AS order_year,
       MONTH(payment_date) AS order_month,
       SUM(amount) AS total_revenue
FROM Payments
GROUP BY YEAR(payment_date), MONTH(payment_date);

SELECT * FROM Monthly_Revenue;


-- QUESTION 45: RETRIEVE AND ANALYSE DATA FROM VIEWS

SELECT *
FROM Customer_Order_Summary
ORDER BY total_purchase_amount DESC;

SELECT *
FROM Product_Stock_Status
WHERE stock_status = 'Low Stock';

SELECT *
FROM Monthly_Revenue
ORDER BY total_revenue DESC;


