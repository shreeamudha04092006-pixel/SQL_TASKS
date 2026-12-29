
-- TASK 4: JOINS AND SUBQUERIES


USE RetailManagementDB;

-- QUESTION 22: CUSTOMER NAMES WITH ORDER DETAILS USING INNER JOIN

SELECT Customers.name,
       Orders.order_id,
       Orders.order_date,
       Orders.status
FROM Customers
INNER JOIN Orders
ON Customers.customer_id = Orders.customer_id;


-- QUESTION 23: DISPLAY ALL CUSTOMERS USING LEFT JOIN

SELECT Customers.name,
       Orders.order_id,
       Orders.order_date
FROM Customers
LEFT JOIN Orders
ON Customers.customer_id = Orders.customer_id;


-- QUESTION 24: PRODUCT NAMES AND ORDER QUANTITIES

SELECT Products.product_name,
       Order_Items.quantity
FROM Products
INNER JOIN Order_Items
ON Products.product_id = Order_Items.product_id;


-- QUESTION 25: CUSTOMERS WHO HAVE NEVER PLACED AN ORDER

SELECT name
FROM Customers
WHERE customer_id NOT IN
(
    SELECT customer_id
    FROM Orders
);


-- QUESTION 26: PRODUCTS PRICED ABOVE AVERAGE PRICE

SELECT product_name, price
FROM Products
WHERE price >
(
    SELECT AVG(price)
    FROM Products
);


-- QUESTION 27: CUSTOMERS WHO PLACED MORE ORDERS THAN AVERAGE

SELECT Customers.name,
       COUNT(Orders.order_id) AS total_orders
FROM Customers
LEFT JOIN Orders
ON Customers.customer_id = Orders.customer_id
GROUP BY Customers.customer_id, Customers.name
HAVING COUNT(Orders.order_id) >
(
    SELECT AVG(order_count)
    FROM
    (
        SELECT COUNT(order_id) AS order_count
        FROM Orders
        GROUP BY customer_id
    ) AS average_orders
);


-- QUESTION 28: CUSTOMER NAMES AND TOTAL PURCHASE AMOUNT

SELECT Customers.name,
       SUM(Order_Items.quantity * Order_Items.unit_price)
       AS total_purchase_amount
FROM Customers
INNER JOIN Orders
ON Customers.customer_id = Orders.customer_id
INNER JOIN Order_Items
ON Orders.order_id = Order_Items.order_id
GROUP BY Customers.customer_id, Customers.name;


-- QUESTION 29: PRODUCTS THAT HAVE NEVER BEEN ORDERED

SELECT Products.product_name
FROM Products
LEFT JOIN Order_Items
ON Products.product_id = Order_Items.product_id
WHERE Order_Items.product_id IS NULL;

