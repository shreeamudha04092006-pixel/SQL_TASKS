
-- TASK 5: COMMON TABLE EXPRESSIONS 

USE RetailManagementDB;

-- QUESTION 30: CUSTOMERS WHOSE TOTAL PURCHASES EXCEED 20000

WITH CustomerSales AS
(
    SELECT Orders.customer_id,
           SUM(Order_Items.quantity * Order_Items.unit_price) AS total_sales
    FROM Orders
    INNER JOIN Order_Items
    ON Orders.order_id = Order_Items.order_id
    GROUP BY Orders.customer_id
)
SELECT Customers.name, CustomerSales.total_sales
FROM Customers
INNER JOIN CustomerSales
ON Customers.customer_id = CustomerSales.customer_id
WHERE CustomerSales.total_sales > 20000;


-- QUESTION 31: TOP FIVE CUSTOMERS BASED ON TOTAL SALES

WITH CustomerSales AS
(
    SELECT Orders.customer_id,
           SUM(Order_Items.quantity * Order_Items.unit_price) AS total_sales
    FROM Orders
    INNER JOIN Order_Items
    ON Orders.order_id = Order_Items.order_id
    GROUP BY Orders.customer_id
)
SELECT Customers.name, CustomerSales.total_sales
FROM Customers
INNER JOIN CustomerSales
ON Customers.customer_id = CustomerSales.customer_id
ORDER BY CustomerSales.total_sales DESC
LIMIT 5;


-- QUESTION 32: CALCULATE MONTHLY REVENUE USING CTE

WITH MonthlyRevenue AS
(
    SELECT YEAR(payment_date) AS order_year,
           MONTH(payment_date) AS order_month,
           SUM(amount) AS total_revenue
    FROM Payments
    GROUP BY YEAR(payment_date), MONTH(payment_date)
)
SELECT *
FROM MonthlyRevenue
ORDER BY order_year, order_month;


-- QUESTION 33: PRODUCTS WHOSE SALES QUANTITY IS GREATER THAN AVERAGE

WITH ProductSales AS
(
    SELECT product_id, SUM(quantity) AS total_quantity
    FROM Order_Items
    GROUP BY product_id
)
SELECT Products.product_name, ProductSales.total_quantity
FROM Products
INNER JOIN ProductSales
ON Products.product_id = ProductSales.product_id
WHERE ProductSales.total_quantity >
(
    SELECT AVG(total_quantity)
    FROM ProductSales
);


-- QUESTION 34: CUSTOMER-WISE ORDER COUNT AND TOTAL REVENUE USING MULTIPLE CTEs

WITH OrderCount AS
(
    SELECT customer_id, COUNT(*) AS total_orders
    FROM Orders
    GROUP BY customer_id
),
CustomerRevenue AS
(
    SELECT Orders.customer_id,
           SUM(Order_Items.quantity * Order_Items.unit_price) AS total_revenue
    FROM Orders
    INNER JOIN Order_Items
    ON Orders.order_id = Order_Items.order_id
    GROUP BY Orders.customer_id
)
SELECT Customers.name,
       COALESCE(OrderCount.total_orders, 0) AS total_orders,
       COALESCE(CustomerRevenue.total_revenue, 0) AS total_revenue
FROM Customers
LEFT JOIN OrderCount
ON Customers.customer_id = OrderCount.customer_id
LEFT JOIN CustomerRevenue
ON Customers.customer_id = CustomerRevenue.customer_id;


