@delimiter @@;
CREATE PROCEDURE place_order(
    IN p_payment_reference VARCHAR(64),
    IN p_user_ssn CHAR(12),
    IN p1 INT, IN q1 INT,
    IN p2 INT, IN q2 INT,
    IN p3 INT, IN q3 INT)
MODIFIES SQL DATA
BEGIN ATOMIC

    DECLARE price FLOAT;
    DECLARE disc INT;
    declare vat FLOAT;

DECLARE UNDO HANDLER FOR SQLEXCEPTION
        RESIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Order failed: not enough stock or invalid input';
    
    INSERT INTO orders (payment_reference, order_date_time, date_of_last_change, order_status, tracking_number, user_ssn)   
    VALUES (p_payment_reference, LOCALTIMESTAMP, LOCALTIMESTAMP, 2, NULL, p_user_ssn);
    --product 1
    select price_without_tax, discount, VAT INTO price, disc, vat
    from product WHERE product_id = p1;

    INSERT INTO order_has_products (quantity, price_of_product, payment_reference, product_id)
    VALUES (q1, (price * (100-disc))/100 * (1 + vat), p_payment_reference, p1);
    --product 2
    select price_without_tax, discount, VAT INTO price, disc, vat
    from product WHERE product_id = p2;

    INSERT INTO order_has_products (quantity, price_of_product, payment_reference, product_id)
    VALUES (q2, (price * (100-disc))/100 * (1 + vat), p_payment_reference, p2);
    --product 3
    select price_without_tax, discount, VAT INTO price, disc, vat
    from product WHERE product_id = p3;

    INSERT INTO order_has_products (quantity, price_of_product, payment_reference, product_id)
    VALUES (q3, (price * (100-disc))/100 * (1 + vat), p_payment_reference, p3);
  
    UPDATE product
    SET stock_quantity = stock_quantity - q1
    WHERE product_id = p1;

    UPDATE product
    SET stock_quantity = stock_quantity - q2
    WHERE product_id = p2;

    UPDATE product
    SET stock_quantity = stock_quantity - q3
    WHERE product_id = p3;
END
@@
@delimiter ;@@





SELECT product_id, title, stock_quantity FROM product WHERE product_id IN (3, 5, 10);
CALL place_order('PAY-2026-0010', '198505152345', 3, 1, 5, 2, 10, 3);
SELECT product_id, title, stock_quantity FROM product WHERE product_id IN (3, 5, 10);

SELECT product_id, title, stock_quantity FROM product WHERE product_id IN (6, 7, 9);
CALL place_order('PAY-2026-0011', '198505152345', 6, 1, 7, 1, 9, 10);
SELECT product_id, title, stock_quantity FROM product WHERE product_id IN (6, 7, 9);
