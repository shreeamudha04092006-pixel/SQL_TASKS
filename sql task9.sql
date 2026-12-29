
-- TASK 9: TRIGGERS


USE RetailManagementDB;

-- QUESTION 51 & 52:
-- REDUCE STOCK AND PREVENT NEGATIVE STOCK

DELIMITER //

CREATE TRIGGER Reduce_Product_Stock
BEFORE INSERT ON Order_Items
FOR EACH ROW
BEGIN
    DECLARE available_stock INT;

    SELECT stock INTO available_stock
    FROM Products
    WHERE product_id = NEW.product_id;

    IF available_stock IS NULL THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Product not found';

    ELSEIF available_stock < NEW.quantity THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Insufficient stock';

    ELSE
        UPDATE Products
        SET stock = stock - NEW.quantity
        WHERE product_id = NEW.product_id;
    END IF;
END //


-- QUESTION 53: AUTOMATICALLY UPDATE updated_at

CREATE TRIGGER Update_Product_Timestamp
BEFORE UPDATE ON Products
FOR EACH ROW
BEGIN
    SET NEW.updated_at = CURRENT_TIMESTAMP;
END //


-- QUESTION 54: CREATE PRICE AUDIT TABLE

CREATE TABLE Product_Price_Audit
(
    audit_id INT AUTO_INCREMENT PRIMARY KEY,
    product_id INT,
    old_price DECIMAL(10,2),
    new_price DECIMAL(10,2),
    changed_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
) //


-- QUESTION 55: STORE OLD AND NEW PRODUCT PRICES

CREATE TRIGGER Product_Price_Change
AFTER UPDATE ON Products
FOR EACH ROW
BEGIN
    IF OLD.price <> NEW.price THEN
        INSERT INTO Product_Price_Audit
        (product_id, old_price, new_price)
        VALUES
        (OLD.product_id, OLD.price, NEW.price);
    END IF;
END //

DELIMITER ;


-- CHECK TRIGGER OUTPUT

UPDATE Products
SET price = price + 100
WHERE product_id = 101;

SELECT * FROM Product_Price_Audit;

SELECT * FROM Products;


