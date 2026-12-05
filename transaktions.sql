-- procedures

CREATE PROCEDURE order_product(IN p_payment_reference varchar(64), IN p_product_id int, IN p_quantity int)
BEGIN

    DECLARE v_price_of_product float;
    DECLARE v_stock_quantity INT;

    -- get  price of product and stock quantity
    SELECT price_without_tax, stock_quantity INTO v_price_of_product, v_stock_quantity
    FROM product
    WHERE product_id = p_product_id;

    -- check if enough stock
    IF v_stock_quantity >= p_quantity THEN
        -- insert into order_has_products
        INSERT INTO order_has_products (quantity, price_of_product, payment_reference, product_id)
        VALUES (p_quantity, v_price_of_product, p_payment_reference, p_product_id);

        -- update stock quantity in the product table
        UPDATE product
        SET stock_quantity = stock_quantity - p_quantity
        WHERE product_id = p_product_id;
    ELSE
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'not enough stock';
    END IF;
END;
