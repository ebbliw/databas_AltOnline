CREATE TABLE user (
    ssn INT PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    phone_number VARCHAR(16) UNIQUE,
    password varchar(50) NOT NULL,
    is_subscribed BOOLEAN DEFAULT FALSE
);

CREATE TABLE product (
    product_id INT PRIMARY KEY,
    title varchar(100) NOT NULL,
    discount INT DEFAULT 0,
    short_description varchar(500) NOT NULL,
    long_description varchar(2000) NOT NULL,
    link_to_product_page varchar(500) NOT NULL,
    price_without_tax float NOT NULL,
    stock_quantity INT NOT NULL,
    VAT float NOT NULL,
);

CREATE TABLE user_review (
    rating int NOT NULL,
    review_text varchar(500) NOT NULL,
    reviwer int NOT NULL,
    product_id int NOT NULL,

    constraint fk_reviewer FOREIGN KEY (reviwer) REFERENCES user(ssn),
    constraint fk_product FOREIGN KEY (product_id) REFERENCES product(product_id),
);

CREATE TABLE order (
    payment_reference varchar(64) PRIMARY KEY,
    order_date_time TIMESTAMP NOT NULL
);