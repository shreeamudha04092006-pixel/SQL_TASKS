-- TASK 1: DATABASE CREATION

DROP DATABASE IF EXISTS RetailManagementDB;

CREATE DATABASE RetailManagementDB;

USE RetailManagementDB;

-- CREATE CUSTOMERS TABLE

CREATE TABLE Customers (
    customer_id INT PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    email VARCHAR(120) NOT NULL UNIQUE,
    city VARCHAR(60) NOT NULL,
    registration_date DATE NOT NULL
);

-- CREATE PRODUCTS TABLE

CREATE TABLE Products (
    product_id INT PRIMARY KEY,
    product_name VARCHAR(100) NOT NULL,
    category VARCHAR(50) NOT NULL,
    price DECIMAL(10,2) NOT NULL CHECK (price >= 0),
    stock INT NOT NULL DEFAULT 0 CHECK (stock >= 0),
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
        ON UPDATE CURRENT_TIMESTAMP
);

-- CHECK TABLES

SHOW TABLES;

DESC Customers;

DESC Products;
-- CREATE EMPLOYEES TABLE

CREATE TABLE Employees (
    employee_id INT PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    department VARCHAR(60) NOT NULL,
    salary DECIMAL(10,2) NOT NULL CHECK (salary > 0)
);

DESC Employees;
-- CREATE ORDERS TABLE

CREATE TABLE Orders (
    order_id INT PRIMARY KEY,
    customer_id INT NOT NULL,
    order_date DATE NOT NULL,
    status VARCHAR(20) DEFAULT 'Pending',

    FOREIGN KEY (customer_id)
    REFERENCES Customers(customer_id)
);

DESC Orders;
-- CREATE ORDERS TABLE

CREATE TABLE Orders (
    order_id INT PRIMARY KEY,
    customer_id INT NOT NULL,
    order_date DATE NOT NULL,
    status VARCHAR(20) DEFAULT 'Pending',

    FOREIGN KEY (customer_id)
    REFERENCES Customers(customer_id)
);

DESC Orders;
-- CREATE ORDER_ITEMS TABLE

CREATE TABLE Order_Items (
    item_id INT PRIMARY KEY,
    order_id INT NOT NULL,
    product_id INT NOT NULL,
    quantity INT NOT NULL CHECK (quantity > 0),
    unit_price DECIMAL(10,2) NOT NULL,

    FOREIGN KEY (order_id)
    REFERENCES Orders(order_id)
    ON DELETE CASCADE,

    FOREIGN KEY (product_id)
    REFERENCES Products(product_id)
);

DESC Order_Items;
-- CREATE PAYMENTS TABLE

CREATE TABLE Payments (
    payment_id INT PRIMARY KEY,
    order_id INT NOT NULL,
    amount DECIMAL(10,2) NOT NULL,
    payment_date DATE NOT NULL,

    FOREIGN KEY (order_id)
    REFERENCES Orders(order_id)
    ON DELETE CASCADE
);

DESC Payments;
-- DISPLAY ALL TABLES

SHOW TABLES;