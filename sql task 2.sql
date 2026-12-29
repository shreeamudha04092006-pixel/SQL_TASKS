
-- TASK 2: DDL AND DML OPERATIONS

-- QUESTION 5: INSERT 10 CUSTOMERS

INSERT INTO Customers VALUES
(1,'Anitha','anitha@gmail.com','Chennai','2025-01-10'),
(2,'Bala','bala@gmail.com','Madurai','2025-02-15'),
(3,'Charu','charu@gmail.com','Chennai','2025-03-20'),
(4,'Deepak','deepak@gmail.com','Coimbatore','2025-04-12'),
(5,'Ezhil','ezhil@gmail.com','Trichy','2025-05-18'),
(6,'Farah','farah@gmail.com','Chennai','2025-06-22'),
(7,'Gokul','gokul@gmail.com','Salem','2025-07-09'),
(8,'Hari','hari@gmail.com','Madurai','2025-08-14'),
(9,'Indhu','indhu@gmail.com','Coimbatore','2025-09-25'),
(10,'Kavin','kavin@gmail.com','Chennai','2025-10-30');

SELECT * FROM Customers;


-- INSERT 8 PRODUCTS

INSERT INTO Products
(product_id,product_name,category,price,stock)
VALUES
(101,'Laptop','Electronics',45000,30),
(102,'Mobile','Electronics',18000,50),
(103,'Headphones','Electronics',2500,80),
(104,'Chair','Furniture',5500,25),
(105,'Table','Furniture',7000,20),
(106,'Notebook','Stationery',500,100),
(107,'Printer','Electronics',12000,15),
(108,'Pen','Stationery',250,150);

SELECT * FROM Products;


-- INSERT 5 EMPLOYEES

INSERT INTO Employees VALUES
(201,'Ravi','Sales',35000),
(202,'Meena','Sales',42000),
(203,'Arun','IT',55000),
(204,'Priya','IT',65000),
(205,'Karthik','HR',40000);

SELECT * FROM Employees;


-- INSERT 10 ORDERS

INSERT INTO Orders VALUES
(1001,1,'2026-01-05','Completed'),
(1002,2,'2026-01-12','Completed'),
(1003,3,'2026-02-03','Completed'),
(1004,1,'2026-02-15','Completed'),
(1005,4,'2026-03-08','Completed'),
(1006,5,'2026-03-18','Completed'),
(1007,6,'2026-04-10','Completed'),
(1008,7,'2026-04-20','Cancelled'),
(1009,8,'2026-05-02','Completed'),
(1010,9,'2026-05-15','Completed');

SELECT * FROM Orders;


-- INSERT 15 ORDER ITEMS

INSERT INTO Order_Items VALUES
(1,1001,101,1,45000),
(2,1001,103,2,2500),
(3,1002,102,1,18000),
(4,1002,106,4,500),
(5,1003,104,2,5500),
(6,1004,107,1,12000),
(7,1004,108,5,250),
(8,1005,105,1,7000),
(9,1005,103,1,2500),
(10,1006,102,2,18000),
(11,1007,106,10,500),
(12,1008,108,2,250),
(13,1009,101,1,45000),
(14,1009,104,1,5500),
(15,1010,107,1,12000);

SELECT * FROM Order_Items;


-- INSERT 10 PAYMENTS

INSERT INTO Payments VALUES
(501,1001,50000,'2026-01-05'),
(502,1002,20000,'2026-01-12'),
(503,1003,11000,'2026-02-03'),
(504,1004,13250,'2026-02-15'),
(505,1005,9500,'2026-03-08'),
(506,1006,36000,'2026-03-18'),
(507,1007,5000,'2026-04-10'),
(508,1008,500,'2026-04-20'),
(509,1009,50500,'2026-05-02'),
(510,1010,12000,'2026-05-15');

SELECT * FROM Payments;


-- QUESTION 6: ADD NEW COLUMN

ALTER TABLE Customers
ADD phone_number VARCHAR(20);

DESC Customers;


-- QUESTION 7: MODIFY DATA TYPE

ALTER TABLE Customers
MODIFY city VARCHAR(80) NOT NULL;

DESC Customers;


-- QUESTION 8: RENAME COLUMN

ALTER TABLE Employees
RENAME COLUMN name TO employee_name;

DESC Employees;


-- QUESTION 9: INCREASE PRICE BY 10%

UPDATE Products
SET price = price * 1.10
WHERE category = 'Electronics';

SELECT * FROM Products;


-- QUESTION 10: DELETE CANCELLED ORDERS

DELETE FROM Orders
WHERE status = 'Cancelled';

SELECT * FROM Orders;


-- QUESTION 11: INSERT, UPDATE AND DELETE

-- INSERT

INSERT INTO Customers
(customer_id,name,email,city,registration_date)
VALUES
(11,'Test','test@gmail.com','Chennai','2026-06-01');

-- UPDATE

UPDATE Customers
SET city = 'Vellore'
WHERE customer_id = 11;

-- DELETE

DELETE FROM Customers
WHERE customer_id = 11;

-- DISPLAY FINAL CUSTOMER DETAILS

SELECT * FROM Customers;



