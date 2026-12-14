-- Task 0

ALTER TABLE product
  ADD CONSTRAINT chk_stock_nonnegative CHECK (stock_quantity >= 0);

UPDATE product SET stock_quantity = -1 WHERE product_id = 1;

-- Task 1
SELECT product_id, title, stock_quantity FROM product WHERE product_id IN (3, 5, 10);

START TRANSACTION;

INSERT INTO orders (payment_reference, order_date_time, date_of_last_change, order_status, tracking_number, user_ssn)
VALUES ('PAY-2026-0002', TIMESTAMP '2026-12-05 10:12:00', TIMESTAMP '2026-12-05 10:12:00', 2, NULL, '199001011234');

INSERT INTO order_has_products (quantity, price_of_product, payment_reference, product_id) VALUES (1, 6174.05, 'PAY-2026-0002', 3);   -- Iphone X, 5 % off
INSERT INTO order_has_products (quantity, price_of_product, payment_reference, product_id) VALUES (2, 2039.15, 'PAY-2026-0002', 5);   -- Headphones, 15 % off
INSERT INTO order_has_products (quantity, price_of_product, payment_reference, product_id) VALUES (1,  799.00, 'PAY-2026-0002', 10);  -- LED Lamp

UPDATE product SET stock_quantity = stock_quantity - 1 WHERE product_id = 3;
UPDATE product SET stock_quantity = stock_quantity - 2 WHERE product_id = 5;
UPDATE product SET stock_quantity = stock_quantity - 1 WHERE product_id = 10;

COMMIT;

-- constraint on dining table

SELECT product_id, title, stock_quantity FROM product WHERE product_id IN (6, 7, 9);

START TRANSACTION;

INSERT INTO orders (payment_reference, order_date_time, date_of_last_change, order_status, tracking_number, user_ssn)
VALUES ('PAY-2026-0003', TIMESTAMP '2026-12-05 10:12:00', TIMESTAMP '2026-12-05 10:12:00', 2, NULL, '198505152345');
INSERT INTO order_has_products (quantity, price_of_product, payment_reference, product_id) VALUES (1,  999.00, 'PAY-2026-0003', 6);
INSERT INTO order_has_products (quantity, price_of_product, payment_reference, product_id) VALUES (1,  549.00, 'PAY-2026-0003', 7);
INSERT INTO order_has_products (quantity, price_of_product, payment_reference, product_id) VALUES (10, 4999.00, 'PAY-2026-0003', 9);

UPDATE product SET stock_quantity = stock_quantity - 1  WHERE product_id = 6;
UPDATE product SET stock_quantity = stock_quantity - 1  WHERE product_id = 7;
UPDATE product SET stock_quantity = stock_quantity - 10 WHERE product_id = 9;   -- error here: 5 - 10 < 0

ROLLBACK;