CREATE TABLE postal_code (
    postal_code VARCHAR(10) NOT NULL,
    country VARCHAR(50) NOT NULL,
    city VARCHAR(50) NOT NULL,

    constraint pk_postal_code PRIMARY KEY (postal_code, country)
);

CREATE TABLE users (
    ssn CHAR(12) PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    phone_number VARCHAR(16) UNIQUE,
    password varchar(255) NOT NULL,
    is_subscribed BOOLEAN DEFAULT FALSE,
    street_name VARCHAR(100) NOT NULL,
    street_number VARCHAR(10) NOT NULL,
    postal_code VARCHAR(10) NOT NULL,
    country VARCHAR(50) NOT NULL,

    constraint fk_postal_code FOREIGN KEY (postal_code, country) REFERENCES postal_code(postal_code, country)
);

CREATE TABLE product (
    product_id INT PRIMARY KEY,
    title varchar(100) NOT NULL,
    discount INT DEFAULT 0,
    short_description varchar(500) NOT NULL,
    long_description varchar(2000) NOT NULL,
    link_to_product_page varchar(500) NOT NULL,
    price_without_tax float NOT NULL,
    VAT float NOT NULL,
    stock_quantity INT NOT NULL ,
    is_featured BOOLEAN DEFAULT FALSE
);

CREATE TABLE user_review (
    rating int NOT NULL,
    review_text varchar(500) NOT NULL,
    reviwer CHAR(12) NOT NULL,
    product_id int NOT NULL,

    constraint fk_reviewer FOREIGN KEY (reviwer) REFERENCES users(ssn),
    constraint review_product_id FOREIGN KEY (product_id) REFERENCES product(product_id)
);

CREATE TABLE orders (
    payment_reference varchar(64) PRIMARY KEY,
    order_date_time TIMESTAMP NOT NULL,
    date_of_last_change TIMESTAMP NOT NULL,
    order_status int NOT NULL,
    tracking_number bigint UNIQUE,
    user_ssn CHAR(12) NOT NULL,
    constraint fk_user FOREIGN KEY (user_ssn) REFERENCES users(ssn)
);

CREATE TABLE department (
    dept_id INT PRIMARY KEY,
    title varchar(100) NOT NULL,
    long_description varchar(1000) NOT NULL,
    short_description varchar(500) NOT NULL,
    page_link varchar(500) NOT NULL,
    child_of int REFERENCES department(dept_id)
);

CREATE TABLE order_has_products (
    quantity INT NOT NULL,
    price_of_product float NOT NULL,
    payment_reference varchar(64) NOT NULL,
    product_id int NOT NULL,
    constraint fk_order FOREIGN KEY (payment_reference) REFERENCES orders(payment_reference),
    constraint order_product_id FOREIGN KEY (product_id) REFERENCES product(product_id),
    CONSTRAINT pk_order_product PRIMARY KEY (payment_reference, product_id)
);

CREATE TABLE leaf_dept_contains_product (
    dept_id INT NOT NULL,
    product_id INT NOT NULL,
    constraint fk_dept FOREIGN KEY (dept_id) REFERENCES department(dept_id),
    constraint dept_product_id FOREIGN KEY (product_id) REFERENCES product(product_id),
    CONSTRAINT pk_dept_product PRIMARY KEY (dept_id, product_id)
);

CREATE TABLE keywords (
    keyword varchar(50) NOT NULL,
    product_id INT NOT NULL,
    constraint keyword_product_id FOREIGN KEY (product_id) REFERENCES product(product_id),
    CONSTRAINT pk_keyword_product PRIMARY KEY (keyword, product_id)
);