-- =====================================================================
-- Seed data for the webshop schema
-- Target: PostgreSQL ("order" and "user" are reserved words, so they
-- are double-quoted). For MySQL, swap the double quotes for backticks.
--
-- Assumptions about the custom types:
--   order.status        custom(2) -> 2-char code:
--                         'PE' pending, 'PA' paid, 'SH' shipped,
--                         'DE' delivered, 'CA' cancelled
--   user.is_subscribed  custom(1) -> 'Y' / 'N'
--   user.phone_number   custom(16) -> E.164 string, e.g. '+46701234561'
-- Other conventions:
--   discount  = percent off (NULL = no discount)
--   VAT       = percent (25 standard, 12 food in Sweden)
--   order_has_products.price_of_product = unit price paid incl. VAT and
--     discount, rounded to whole SEK
--   passwords are placeholders, not real hashes
-- Insert order follows the foreign keys.
-- =====================================================================

BEGIN;

-- ---------------------------------------------------------------------
-- users
-- ---------------------------------------------------------------------
INSERT INTO "users" (ssn, first_name, last_name, email, phone_number, password, is_subscribed,
                    street_name, street_number, city, postal_code, country) VALUES
  (100000001, 'Anna',  'Lindqvist', 'anna.lindqvist@example.com', '+46701234561', 'demo_pw_anna',  'Y', 'Drottninggatan',      '12',  'Stockholm',  11151, 'Sweden'),
  (100000002, 'Erik',  'Johansson', 'erik.johansson@example.com', '+46702345672', 'demo_pw_erik',  'N', 'Kungsgatan',          '45',  'Göteborg',   41119, 'Sweden'),
  (100000003, 'Sara',  'Nilsson',   'sara.nilsson@example.com',   NULL,           'demo_pw_sara',  'Y', 'Storgatan',           '7',   'Uppsala',    75331, 'Sweden'),
  (100000004, 'Johan', 'Berg',      'johan.berg@example.com',     '+46704567894', 'demo_pw_johan', 'N', 'Södra Förstadsgatan', '22B', 'Malmö',      21143, 'Sweden'),
  (100000005, 'Maja',  'Andersson', 'maja.andersson@example.com', '+46705678905', 'demo_pw_maja',  'Y', 'Ågatan',              '3',   'Linköping',  58222, 'Sweden'),
  (100000006, 'Lars',  'Mikkelsen', 'lars.mikkelsen@example.com', '+4520123456',  'demo_pw_lars',  'N', 'Vesterbrogade',       '101', 'København',   1620, 'Denmark'),
  (100000007, 'Elin',  'Karlsson',  'elin.karlsson@example.com',  '+46707890127', 'demo_pw_elin',  'Y', 'Stora Gatan',         '18',  'Västerås',   72211, 'Sweden'),
  (100000008, 'Oskar', 'Ek',        'oskar.ek@example.com',       NULL,           'demo_pw_oskar', 'N', 'Rådhusesplanaden',    '9',   'Umeå',       90326, 'Sweden');

-- ---------------------------------------------------------------------
-- department (roots first, then children; parent_of = parent dept id)
-- ---------------------------------------------------------------------
INSERT INTO department (dept_id, title, long_description, short_description, page_link, parent_of) VALUES
  (1,  'Electronics',       'Everything with a plug or a battery: computers, audio and accessories from trusted brands.', 'Computers, audio and gadgets.',        'https://shop.example.com/departments/electronics',          NULL),
  (2,  'Home & Kitchen',    'Quality gear for the kitchen and home, from coffee equipment to cookware that lasts.',        'Kitchen and home essentials.',         'https://shop.example.com/departments/home-kitchen',         NULL),
  (3,  'Sports & Outdoors', 'Equipment for running, hiking and camping in every season.',                                  'Gear for active people.',              'https://shop.example.com/departments/sports-outdoors',      NULL),
  (4,  'Computers',         'Laptops and the accessories that make them better to work with.',                             'Laptops and accessories.',             'https://shop.example.com/departments/computers',            1),
  (5,  'Audio',             'Headphones, earbuds and speakers for home and on the go.',                                    'Headphones and speakers.',             'https://shop.example.com/departments/audio',                1),
  (6,  'Laptops',           'Lightweight ultrabooks and powerful work laptops.',                                           'Portable computers.',                  'https://shop.example.com/departments/laptops',              4),
  (7,  'Computer Accessories', 'Mice, keyboards, docks and other peripherals.',                                            'Peripherals for your setup.',          'https://shop.example.com/departments/computer-accessories', 4),
  (8,  'Headphones',        'Over-ear, on-ear and in-ear headphones, wired and wireless.',                                 'Listen your way.',                     'https://shop.example.com/departments/headphones',           5),
  (9,  'Speakers',          'Portable Bluetooth speakers and home soundbars.',                                             'Fill the room with sound.',            'https://shop.example.com/departments/speakers',             5),
  (10, 'Coffee & Tea',      'Beans, brewers and accessories for the perfect cup.',                                         'Coffee and tea gear.',                 'https://shop.example.com/departments/coffee-tea',           2),
  (11, 'Cookware',          'Pans, pots and skillets built to last a lifetime.',                                           'Pots and pans.',                       'https://shop.example.com/departments/cookware',             2),
  (12, 'Running',           'Shoes and accessories for road and trail running.',                                           'Run further.',                         'https://shop.example.com/departments/running',              3),
  (13, 'Camping',           'Tents and gear for nights under the open sky.',                                               'Sleep outdoors.',                      'https://shop.example.com/departments/camping',              3),
  (14, 'Phones',            'Smartphones and phone accessories from leading brands.',                                      'Smartphones and accessories.',         'https://shop.example.com/departments/phones',               1),
  (15, 'Kitchen Appliances','Kettles, blenders and other small appliances for the kitchen.',                               'Small kitchen appliances.',            'https://shop.example.com/departments/kitchen-appliances',   2),
  (16, 'Cycling',           'Lights, locks and accessories for city and road cycling.',                                    'Ride safe.',                           'https://shop.example.com/departments/cycling',              3);

-- ---------------------------------------------------------------------
-- product (prices in SEK excl. VAT)
-- ---------------------------------------------------------------------
INSERT INTO product (product_id, title, discount, short_description, long_description, link_to_product_page,
                     price_without_tax, stock_quantity, "VAT") VALUES
  (1,  'Nordic Pro 14 Laptop',        NULL, '14" work laptop with 32 GB RAM and 1 TB SSD.',             'A durable aluminium laptop with a 14-inch 2.8K display, 32 GB RAM, 1 TB SSD and all-day battery life. Built for developers and creators.', 'https://shop.example.com/products/nordic-pro-14-laptop',      11999.20, 25,  25),
  (2,  'Nordic Air 13 Laptop',        10,   'Ultralight 13" laptop, under 1.1 kg.',                     'A fanless 13-inch ultrabook weighing just 1.08 kg, with 16 GB RAM, 512 GB SSD and a bright 400-nit display.',                         'https://shop.example.com/products/nordic-air-13-laptop',      9599.20,  40,  25),
  (3,  'Wireless Mouse M2',           NULL, 'Quiet ergonomic wireless mouse.',                          'An ergonomic mouse with silent clicks, USB-C charging and up to 70 days of battery life. Connects via Bluetooth or USB receiver.',     'https://shop.example.com/products/wireless-mouse-m2',         319.20,   180, 25),
  (4,  'USB-C Docking Station',       15,   '11-in-1 dock with dual HDMI and 100 W charging.',          'Connect two external monitors, Ethernet, SD cards and five USB devices through a single USB-C cable with 100 W pass-through charging.', 'https://shop.example.com/products/usb-c-docking-station',     1199.20,  60,  25),
  (5,  'Mechanical Keyboard K87',     NULL, 'Tenkeyless mechanical keyboard, Nordic layout.',           'A compact tenkeyless keyboard with hot-swappable brown switches, PBT keycaps and a Nordic ISO layout.',                                'https://shop.example.com/products/mechanical-keyboard-k87',   1039.20,  75,  25),
  (6,  'Silence ANC Headphones',      20,   'Over-ear headphones with active noise cancelling.',        'Wireless over-ear headphones with adaptive noise cancelling, 40 hours of battery life and multipoint Bluetooth.',                     'https://shop.example.com/products/silence-anc-headphones',    2799.20,  50,  25),
  (7,  'Sport Earbuds',               NULL, 'Sweatproof wireless earbuds with ear hooks.',              'IPX5-rated earbuds with secure ear hooks, 9 hours of playback and a charging case that adds another 30 hours.',                       'https://shop.example.com/products/sport-earbuds',             799.20,   120, 25),
  (8,  'Boom Mini Bluetooth Speaker', 25,   'Pocket-sized waterproof speaker.',                         'A rugged IP67 speaker with surprisingly deep bass, 12 hours of playtime and a built-in carabiner.',                                  'https://shop.example.com/products/boom-mini-speaker',         559.20,   200, 25),
  (9,  'Living Room Soundbar',        NULL, 'Dolby Atmos soundbar with wireless subwoofer.',            'A 3.1.2 soundbar with Dolby Atmos, HDMI eARC and a wireless subwoofer for cinematic sound at home.',                                 'https://shop.example.com/products/living-room-soundbar',      3199.20,  15,  25),
  (10, 'Dark Roast Coffee Beans 1kg', NULL, 'Organic dark roast, whole beans.',                         'Organic, fairly traded Arabica beans from Colombia and Ethiopia, roasted dark in small batches in Sweden. Notes of cocoa and caramel.', 'https://shop.example.com/products/dark-roast-coffee-beans-1kg', 205.36, 300, 12),
  (11, 'Pour-Over Coffee Kit',        10,   'Glass dripper, kettle and filters.',                       'Everything you need for pour-over coffee: a glass dripper, a gooseneck kettle, a carafe and 100 paper filters.',                    'https://shop.example.com/products/pour-over-coffee-kit',      479.20,   45,  25),
  (12, 'Cast Iron Skillet 28cm',      NULL, 'Pre-seasoned 28 cm cast iron skillet.',                    'A heavy pre-seasoned cast iron skillet that works on induction, gas, in the oven and over a campfire.',                               'https://shop.example.com/products/cast-iron-skillet-28cm',    639.20,   70,  25),
  (13, 'Trail Running Shoes',         30,   'Grippy, cushioned trail shoes.',                           'Lightweight trail running shoes with an aggressive 5 mm lug outsole, a rock plate and a breathable water-resistant upper.',            'https://shop.example.com/products/trail-running-shoes',       1199.20,  35,  25),
  (14, 'Ultralight 2-Person Tent',    NULL, 'Freestanding 2-person tent, 1.4 kg.',                      'A freestanding three-season tent for two, weighing 1.4 kg, with two doors, two vestibules and a fully taped rainfly.',               'https://shop.example.com/products/ultralight-2p-tent',        3599.20,  0,   25),
  (15, 'Nordic Phone 6',              NULL, '6.1" smartphone with 256 GB storage.',                     'A compact 6.1-inch smartphone with an OLED display, 256 GB storage, a dual camera and two-day battery life.',                         'https://shop.example.com/products/nordic-phone-6',            5599.20,  90,  25),
  (16, 'Electric Kettle 1.7L',        NULL, 'Stainless steel kettle with temperature control.',         'A 1.7-litre stainless steel kettle with five temperature presets, keep-warm function and auto shut-off.',                             'https://shop.example.com/products/electric-kettle-17l',       559.20,   110, 25),
  (17, 'Bike Light Set',              NULL, 'Rechargeable front and rear LED lights.',                  'A USB-C rechargeable bike light set with an 800-lumen front light and a bright rear light, both water resistant.',                   'https://shop.example.com/products/bike-light-set',            399.20,   150, 25);

-- Featured on the homepage. The schema has no column for this, so one is
-- added here; also add it to your DBML:  is_featured boolean [not null, default: false]
ALTER TABLE product ADD COLUMN IF NOT EXISTS is_featured boolean NOT NULL DEFAULT false;
UPDATE product SET is_featured = true WHERE product_id IN (1, 6, 10, 13);

-- ---------------------------------------------------------------------
-- orders
-- ---------------------------------------------------------------------
INSERT INTO "orders" (payment_reference, order_date_time, date_of_last_change, status, tracking_number, "users") VALUES
  ('PAY-2026-0001', '2026-09-03 10:15:00', '2026-09-06 14:02:00', 'DE', 700000000001, 100000001),
  ('PAY-2026-0002', '2026-09-10 19:42:00', '2026-09-13 11:30:00', 'DE', 700000000002, 100000002),
  ('PAY-2026-0003', '2026-10-01 08:05:00', '2026-10-03 16:45:00', 'DE', 700000000003, 100000003),
  ('PAY-2026-0004', '2026-10-12 21:17:00', '2026-10-12 21:40:00', 'CA', NULL,         100000004),
  ('PAY-2026-0005', '2026-10-20 12:30:00', '2026-10-23 09:10:00', 'DE', 700000000005, 100000001),
  ('PAY-2026-0006', '2026-11-05 17:55:00', '2026-11-07 08:20:00', 'SH', 700000000006, 100000005),
  ('PAY-2026-0007', '2026-11-18 13:01:00', '2026-11-20 10:00:00', 'SH', 700000000007, 100000006),
  ('PAY-2026-0008', '2026-11-28 22:48:00', '2026-11-28 22:49:00', 'PA', NULL,         100000007),
  ('PAY-2026-0009', '2026-12-01 07:33:00', '2026-12-01 07:33:00', 'PE', NULL,         100000008),
  ('PAY-2026-0010', '2026-11-25 15:20:00', '2026-11-28 12:15:00', 'DE', 700000000010, 100000002);

-- ---------------------------------------------------------------------
-- order_has_products (price_of_product = unit price incl. VAT & discount)
-- ---------------------------------------------------------------------
INSERT INTO order_has_products (quantity, price_of_product, payment_reference, product_id) VALUES
  (1, 14999, 'PAY-2026-0001', 1),
  (1,   399, 'PAY-2026-0001', 3),
  (1,  2799, 'PAY-2026-0002', 6),
  (3,   230, 'PAY-2026-0003', 10),
  (1,   539, 'PAY-2026-0003', 11),
  (1,  4499, 'PAY-2026-0004', 14),
  (1,   799, 'PAY-2026-0005', 12),
  (2,   230, 'PAY-2026-0005', 10),
  (1,  1049, 'PAY-2026-0006', 13),
  (1,   999, 'PAY-2026-0006', 7),
  (1, 10799, 'PAY-2026-0007', 2),
  (1,  1274, 'PAY-2026-0007', 4),
  (1,  1299, 'PAY-2026-0007', 5),
  (2,   524, 'PAY-2026-0008', 8),
  (1,  3999, 'PAY-2026-0009', 9),
  (1,   230, 'PAY-2026-0010', 10),
  (2,   399, 'PAY-2026-0010', 3);

-- ---------------------------------------------------------------------
-- leaf_dept_contains_product (only leaf departments 6-16)
-- ---------------------------------------------------------------------
INSERT INTO leaf_dept_contains_product (dept_id, product_id) VALUES
  (6,  1),
  (6,  2),
  (7,  3),
  (7,  4),
  (7,  5),
  (8,  6),
  (8,  7),
  (12, 7),   -- sport earbuds also listed under Running
  (9,  8),
  (9,  9),
  (10, 10),
  (10, 11),
  (11, 12),
  (13, 12),  -- skillet also listed under Camping
  (12, 13),
  (13, 14),
  (14, 15),
  (15, 16),
  (16, 17);

-- ---------------------------------------------------------------------
-- keywords
-- ---------------------------------------------------------------------
INSERT INTO keywords (keyword, product_id) VALUES
  ('laptop', 1), ('work', 1), ('32gb', 1),
  ('laptop', 2), ('ultrabook', 2), ('lightweight', 2),
  ('mouse', 3), ('wireless', 3), ('ergonomic', 3),
  ('dock', 4), ('usb-c', 4), ('hdmi', 4),
  ('keyboard', 5), ('mechanical', 5), ('nordic layout', 5),
  ('headphones', 6), ('noise cancelling', 6), ('wireless', 6),
  ('earbuds', 7), ('wireless', 7), ('running', 7),
  ('speaker', 8), ('bluetooth', 8), ('waterproof', 8),
  ('soundbar', 9), ('dolby atmos', 9),
  ('coffee', 10), ('organic', 10), ('dark roast', 10),
  ('coffee', 11), ('pour-over', 11), ('kettle', 11),
  ('skillet', 12), ('cast iron', 12), ('camping', 12),
  ('running', 13), ('shoes', 13), ('trail', 13),
  ('tent', 14), ('camping', 14), ('ultralight', 14),
  ('phone', 15), ('smartphone', 15),
  ('kettle', 16), ('tea', 16),
  ('bike', 17), ('light', 17), ('cycling', 17);

-- ---------------------------------------------------------------------
-- user_review (only for products the reviewer has received)
-- ---------------------------------------------------------------------
INSERT INTO user_review (rating, review_text, reviewer, product) VALUES
  (5, 'Fast, quiet and the battery really lasts a full workday. Best laptop I have owned.',          100000001, 1),
  (4, 'Comfortable and silent. Wish the scroll wheel was a little firmer.',                          100000001, 3),
  (5, 'The noise cancelling is excellent on the train. Very comfortable for long sessions.',         100000002, 6),
  (4, 'Rich and smooth, not bitter at all. A bit pricey but worth it.',                              100000003, 10),
  (5, 'Great starter kit. The gooseneck kettle makes pouring easy.',                                 100000003, 11),
  (5, 'Heavy but cooks beautifully. Came well seasoned out of the box.',                             100000001, 12),
  (3, 'Decent beans, but I prefer a lighter roast for my morning coffee.',                           100000001, 10),
  (4, 'Bought a second one for the office. Pairs quickly with both my laptop and tablet.',           100000002, 3),
  (5, 'My go-to coffee now. Consistent quality every time.',                                         100000002, 10);

COMMIT;