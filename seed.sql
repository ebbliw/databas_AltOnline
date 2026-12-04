-- =========================================================
-- SEED DATA (Mimer SQL) - run after schema.sql
-- =========================================================

-- ---------- Clear existing data ----------
-- DELETE is used instead of TRUNCATE for portability across Mimer versions.
-- Tables that hold foreign keys are emptied first, then the tables they point to.
DELETE FROM order_has_products;
DELETE FROM leaf_dept_contains_product;
DELETE FROM keywords;
DELETE FROM user_review;
DELETE FROM orders;
DELETE FROM users;
DELETE FROM product;
-- Break the self-reference first so no row still points at a parent being deleted.
UPDATE department SET parent_of = NULL;
DELETE FROM department;

-- ---------- Departments ----------
-- Home (1) is the single top-level department.
--   Electronics (2)       -> Laptops (4), Phones (5), Headphones (6)
--   Home and Kitchen (3)  -> Cookware (7), Furniture (8), Lighting (9)
-- parent_of holds the id of the department's PARENT (to be renamed child_of later).
-- Parents are inserted before children so the self-referencing FK is satisfied.
INSERT INTO department (dept_id, title, long_description, short_description, page_link, parent_of) VALUES (1, 'Home', 'Lorem ipsum dolor sit amet, consectetur adipiscing elit. Sed do eiusmod tempor incididunt ut labore et dolore magna aliqua.', 'Welcome to our home department!', '/', NULL);

INSERT INTO department (dept_id, title, long_description, short_description, page_link, parent_of) VALUES (2, 'Electronics', 'Lorem ipsum dolor sit amet, consectetur adipiscing elit. Sed do eiusmod tempor incididunt ut labore et dolore magna aliqua.', 'Lorem ipsum dolor sit amet.', '/electronics', 1);
INSERT INTO department (dept_id, title, long_description, short_description, page_link, parent_of) VALUES (3, 'Home and Kitchen', 'Ut enim ad minim veniam, quis nostrud exercitation ullamco laboris nisi ut aliquip ex ea commodo consequat.', 'Ut enim ad minim veniam.', '/home-kitchen', 1);

INSERT INTO department (dept_id, title, long_description, short_description, page_link, parent_of) VALUES (4, 'Laptops', 'Duis aute irure dolor in reprehenderit in voluptate velit esse cillum dolore eu fugiat nulla pariatur.', 'Duis aute irure dolor.', '/electronics/laptops', 2);
INSERT INTO department (dept_id, title, long_description, short_description, page_link, parent_of) VALUES (5, 'Phones', 'Excepteur sint occaecat cupidatat non proident, sunt in culpa qui officia deserunt mollit anim id est laborum.', 'Excepteur sint occaecat.', '/electronics/phones', 2);
INSERT INTO department (dept_id, title, long_description, short_description, page_link, parent_of) VALUES (6, 'Headphones', 'Sed ut perspiciatis unde omnis iste natus error sit voluptatem accusantium doloremque laudantium.', 'Sed ut perspiciatis.', '/electronics/headphones', 2);


INSERT INTO department (dept_id, title, long_description, short_description, page_link, parent_of) VALUES (7, 'Cookware', 'Nemo enim ipsam voluptatem quia voluptas sit aspernatur aut odit aut fugit.', 'Nemo enim ipsam.', '/home-kitchen/cookware', 3);
INSERT INTO department (dept_id, title, long_description, short_description, page_link, parent_of) VALUES (8, 'Furniture', 'Neque porro quisquam est, qui dolorem ipsum quia dolor sit amet, consectetur, adipisci velit.', 'Neque porro quisquam.', '/home-kitchen/furniture', 3);
INSERT INTO department (dept_id, title, long_description, short_description, page_link, parent_of) VALUES (9, 'Lighting', 'Quis autem vel eum iure reprehenderit qui in ea voluptate velit esse quam nihil molestiae.', 'Quis autem vel eum.', '/home-kitchen/lighting', 3);

-- ---------- Products ----------
INSERT INTO product (product_id, title, discount, short_description, long_description, link_to_product_page, price_without_tax, stock_quantity, VAT) VALUES (1,  'UltraBook 14',                10, 'Lorem ipsum dolor sit amet.',  'Lorem ipsum dolor sit amet, consectetur adipiscing elit, sed do eiusmod tempor.', '/products/ultrabook-14',      7999.00, 25, 0.25);
INSERT INTO product (product_id, title, discount, short_description, long_description, link_to_product_page, price_without_tax, stock_quantity, VAT) VALUES (2,  'Gaming Laptop Pro 16',         0, 'Consectetur adipiscing elit.', 'Ut enim ad minim veniam, quis nostrud exercitation ullamco laboris.',             '/products/gaming-laptop-16', 14999.00, 10, 0.25);
INSERT INTO product (product_id, title, discount, short_description, long_description, link_to_product_page, price_without_tax, stock_quantity, VAT) VALUES (3,  'Iphone X',                     5, 'Sed do eiusmod tempor.',       'Duis aute irure dolor in reprehenderit in voluptate velit esse cillum dolore.',  '/products/smartphone-x',      6499.00, 40, 0.25);
INSERT INTO product (product_id, title, discount, short_description, long_description, link_to_product_page, price_without_tax, stock_quantity, VAT) VALUES (4,  'Iphone Lite',                  0, 'Incididunt ut labore.',        'Excepteur sint occaecat cupidatat non proident, sunt in culpa qui officia.',     '/products/smartphone-lite',   2999.00, 60, 0.25);
INSERT INTO product (product_id, title, discount, short_description, long_description, link_to_product_page, price_without_tax, stock_quantity, VAT) VALUES (5,  'Noise Cancelling Headphones', 15, 'Et dolore magna aliqua.',      'Sed ut perspiciatis unde omnis iste natus error sit voluptatem.',                '/products/nc-headphones',     2399.00, 35, 0.25);
INSERT INTO product (product_id, title, discount, short_description, long_description, link_to_product_page, price_without_tax, stock_quantity, VAT) VALUES (6,  'Wireless Earbuds',             0, 'Ut enim ad minim veniam.',     'Nemo enim ipsam voluptatem quia voluptas sit aspernatur aut odit.',              '/products/wireless-earbuds',   999.00, 80, 0.25);
INSERT INTO product (product_id, title, discount, short_description, long_description, link_to_product_page, price_without_tax, stock_quantity, VAT) VALUES (7,  'Cast Iron Pan',                0, 'Quis nostrud exercitation.',   'Neque porro quisquam est, qui dolorem ipsum quia dolor sit amet.',               '/products/cast-iron-pan',      549.00, 50, 0.25);
INSERT INTO product (product_id, title, discount, short_description, long_description, link_to_product_page, price_without_tax, stock_quantity, VAT) VALUES (8,  'Stainless Steel Pot Set',     20, 'Ullamco laboris nisi.',        'Quis autem vel eum iure reprehenderit qui in ea voluptate velit esse.',          '/products/pot-set',           1299.00, 20, 0.25);
INSERT INTO product (product_id, title, discount, short_description, long_description, link_to_product_page, price_without_tax, stock_quantity, VAT) VALUES (9,  'Oak Dining Table',             0, 'Ut aliquip ex ea commodo.',    'At vero eos et accusamus et iusto odio dignissimos ducimus qui blanditiis.',     '/products/oak-dining-table',  4999.00,  5, 0.25);
INSERT INTO product (product_id, title, discount, short_description, long_description, link_to_product_page, price_without_tax, stock_quantity, VAT) VALUES (10, 'LED Lamp',                     0, 'Duis aute irure dolor.',       'Nam libero tempore, cum soluta nobis est eligendi optio cumque nihil impedit.',  '/products/led-lamp',           799.00, 30, 0.25);
INSERT INTO product (product_id, title, discount, short_description, long_description, link_to_product_page, price_without_tax, stock_quantity, VAT) VALUES (11,  'Laptop case',                0, 'Lorem ipsum dolor sit amet.',  'Lorem ipsum dolor sit amet, consectetur adipiscing elit, sed do eiusmod tempor.', '/products/laptop-case',      699.00, 25, 0.25);


-- ---------- Products in leaf departments ----------
INSERT INTO leaf_dept_contains_product (dept_id, product_id) VALUES (4, 1);   -- Laptops
INSERT INTO leaf_dept_contains_product (dept_id, product_id) VALUES (4, 2);
INSERT INTO leaf_dept_contains_product (dept_id, product_id) VALUES (5, 3);   -- Phones
INSERT INTO leaf_dept_contains_product (dept_id, product_id) VALUES (5, 4);
INSERT INTO leaf_dept_contains_product (dept_id, product_id) VALUES (6, 5);   -- Headphones
INSERT INTO leaf_dept_contains_product (dept_id, product_id) VALUES (6, 6);
INSERT INTO leaf_dept_contains_product (dept_id, product_id) VALUES (7, 7);   -- Cookware
INSERT INTO leaf_dept_contains_product (dept_id, product_id) VALUES (7, 8);
INSERT INTO leaf_dept_contains_product (dept_id, product_id) VALUES (8, 9);   -- Furniture
INSERT INTO leaf_dept_contains_product (dept_id, product_id) VALUES (9, 10);  -- Lighting
INSERT INTO leaf_dept_contains_product (dept_id, product_id) VALUES (1, 2);  -- Lighting
INSERT INTO leaf_dept_contains_product (dept_id, product_id) VALUES (1, 4);  -- Lighting
INSERT INTO leaf_dept_contains_product (dept_id, product_id) VALUES (1, 7);  -- Lighting
INSERT INTO leaf_dept_contains_product (dept_id, product_id) VALUES (4, 11); 

-- ---------- Keywords ----------
INSERT INTO keywords (keyword, product_id) VALUES ('laptop',     1);
INSERT INTO keywords (keyword, product_id) VALUES ('laptop',     2);
INSERT INTO keywords (keyword, product_id) VALUES ('gaming',     2);
INSERT INTO keywords (keyword, product_id) VALUES ('phone',      3);
INSERT INTO keywords (keyword, product_id) VALUES ('phone',      4);
INSERT INTO keywords (keyword, product_id) VALUES ('headphones', 5);
INSERT INTO keywords (keyword, product_id) VALUES ('wireless',   6);
INSERT INTO keywords (keyword, product_id) VALUES ('kitchen',    7);
INSERT INTO keywords (keyword, product_id) VALUES ('kitchen',    8);
INSERT INTO keywords (keyword, product_id) VALUES ('furniture',  9);
INSERT INTO keywords (keyword, product_id) VALUES ('lamp',      10);
INSERT INTO keywords (keyword, product_id) VALUES ('laptop',      11);

-- ---------- Users ----------
INSERT INTO users (ssn, first_name, last_name, email, phone_number, password, is_subscribed) VALUES (1001, 'Anna', 'Svensson',  'anna.svensson@example.com',  '+46701234567', 'hashed_pw_1', TRUE);
INSERT INTO users (ssn, first_name, last_name, email, phone_number, password, is_subscribed) VALUES (1002, 'Erik', 'Johansson', 'erik.johansson@example.com', '+46709876543', 'hashed_pw_2', FALSE);

-- ---------- Reviews ----------
INSERT INTO user_review (rating, review_text, reviwer, product_id) VALUES (5, 'Lorem ipsum dolor sit amet, consectetur adipiscing elit. Great product!',  1001, 1);
INSERT INTO user_review (rating, review_text, reviwer, product_id) VALUES (3, 'Sed ut perspiciatis unde omnis iste natus error sit voluptatem. Decent.', 1002, 1);

-- ---------- Order ----------
-- order_status is an int: 1 = placed, 2 = paid, 3 = shipped, 4 = delivered
INSERT INTO orders (payment_reference, order_date_time, date_of_last_change, order_status, tracking_number, user_ssn) VALUES ('PAY-2026-0001', TIMESTAMP '2026-12-04 13:30:00', TIMESTAMP '2026-12-04 13:30:00', 2, 1234567890123, 1001);

-- UltraBook 14 with 10 % discount
INSERT INTO order_has_products (quantity, price_of_product, payment_reference, product_id) VALUES (1, 7199.10, 'PAY-2026-0001', 1);
-- 2 x Cast Iron Pan
INSERT INTO order_has_products (quantity, price_of_product, payment_reference, product_id) VALUES (2,  549.00, 'PAY-2026-0001', 7);

COMMIT;
