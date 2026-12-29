
-- TASK 8: STORED PROCEDURES


USE RetailManagementDB;

DELIMITER //

-- QUESTION 46: GET CUSTOMER ORDERS

CREATE PROCEDURE GetCustomerOrders(IN cid INT)
BEGIN
    SELECT *
    FROM Orders
    WHERE customer_id = cid;
END //


-- QUESTION 47: UPDATE PRODUCT PRICE

CREATE PROCEDURE UpdateProductPrice(
    IN pid INT,
    IN percentage DECIMAL(5,2)
)
BEGIN
    UPDATE Products
    SET price = price + (price * percentage / 100)
    WHERE product_id = pid;
END //


-- QUESTION 48: REGISTER NEW ORDER AND UPDATE STOCK

CREATE PROCEDURE RegisterNewOrder(
    IN cid INT,
    IN pid INT,
    IN qty INT
)
BEGIN
    DECLARE available_stock INT;
    DECLARE current_price DECIMAL(10,2);
    DECLARE new_order_id INT;
    DECLARE new_item_id INT;

    DECLARE EXIT HANDLER FOR SQLEXCEPTION
    BEGIN
        ROLLBACK;
        RESIGNAL;
    END;

    START TRANSACTION;

    IF qty <= 0 THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Quantity must be greater than zero';
    END IF;

    SELECT stock, price
    INTO available_stock, current_price
    FROM Products
    WHERE product_id = pid
    FOR UPDATE;

    IF available_stock < qty THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Insufficient product stock';
    END IF;

    SET new_order_id = (
        SELECT COALESCE(MAX(order_id), 1000) + 1
        FROM Orders
    );

    SET new_item_id = (
        SELECT COALESCE(MAX(item_id), 0) + 1
        FROM Order_Items
    );

    INSERT INTO Orders
    (order_id, customer_id, order_date, status)
    VALUES
    (new_order_id, cid, CURDATE(), 'Pending');

    INSERT INTO Order_Items
    (item_id, order_id, product_id, quantity, unit_price)
    VALUES
    (new_item_id, new_order_id, pid, qty, current_price);

    UPDATE Products
    SET stock = stock - qty
    WHERE product_id = pid;

    COMMIT;
END //


-- QUESTION 49: EXECUTE THE PROCEDURES

CREATE PROCEDURE RunProcedureExamples()
BEGIN
    CALL GetCustomerOrders(1);
    CALL UpdateProductPrice(101, 5);
END //

DELIMITER ;

CALL GetCustomerOrders(1);

CALL UpdateProductPrice(101, 5);

CALL RegisterNewOrder(1, 101, 1);


-- QUESTION 50: CHECK PROCEDURE RESULTS

SELECT * FROM Orders;

SELECT * FROM Order_Items;

SELECT * FROM Products;


