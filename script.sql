-- Active: 1765124918347@@127.0.0.1@3306@multi_vendor_saas
--CREATE Database
CREATE DATABASE multi_vendor_saas;

-- Part A,B
-- Creating necessary tables according ER diagram (DDL)
CREATE TABLE subscription (
    id BIGINT PRIMARY KEY AUTO_INCREMENT,
    plan_name VARCHAR(100) NOT NULL,
    price DECIMAL(10,2),
    duration TIME,
    features TEXT
);


CREATE TABLE customer(
    id BIGINT PRIMARY KEY AUTO_INCREMENT,
    customer_name VARCHAR(100),
    email VARCHAR(100),
    phone_no VARCHAR(11),
    address VARCHAR(255)
);

-- has a fk subscription id for many to one relationship
CREATE TABLE vendor(
    id BIGINT PRIMARY KEY AUTO_INCREMENT,
    vendor_name VARCHAR(100),
    contact_person VARCHAR(100),
    email VARCHAR(100),
    phone_no VARCHAR(11),
    address VARCHAR(255),
    subscription_id BIGINT,

    FOREIGN KEY(subscription_id) REFERENCES subscription(id)
    ON DELETE SET NULL ON UPDATE CASCADE
);



CREATE TABLE product(
    id BIGINT PRIMARY KEY AUTO_INCREMENT,
    product_name VARCHAR(100),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    description TEXT,
    price DECIMAL(10,2),
    stock_quantity BIGINT,
    is_active BOOLEAN,
    vendor_id BIGINT,

    FOREIGN KEY(vendor_id) REFERENCES vendor(id)
    ON DELETE SET NULL ON UPDATE CASCADE
);


CREATE TABLE category(
    id BIGINT PRIMARY KEY AUTO_INCREMENT,
    category_name VARCHAR(100),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    description TEXT
);

-- for product to category many to many relationship
CREATE TABLE product_category(
    id BIGINT PRIMARY KEY AUTO_INCREMENT,
    product_id BIGINT,
    category_id BIGINT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,

    FOREIGN KEY(product_id) REFERENCES product(id)
    ON DELETE SET NULL ON UPDATE CASCADE,

    FOREIGN KEY(category_id) REFERENCES category(id)
    ON DELETE SET NULL ON UPDATE CASCADE
);



-- has a fk customer_id for many to one relationship
CREATE TABLE order_data(
    id BIGINT PRIMARY KEY AUTO_INCREMENT,
    order_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    total_amount DECIMAL(10,2),
    order_status VARCHAR(20),
    customer_id BIGINT,

    FOREIGN KEY(customer_id) REFERENCES customer(id)
    ON DELETE SET NULL ON UPDATE CASCADE
);


-- for many to many realationships between vendor, order and product
CREATE TABLE order_item(
    id BIGINT PRIMARY KEY AUTO_INCREMENT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    order_id BIGINT,
    product_id BIGINT,
    vendor_id BIGINT,
    quantity BIGINT,
    unit_price DECIMAL(10,2),
    subtotal DECIMAL(10,2),

    FOREIGN KEY(order_id) REFERENCES order_data(id)
    ON DELETE SET NULL ON UPDATE CASCADE,

    FOREIGN KEY(product_id) REFERENCES product(id)
    ON DELETE SET NULL ON UPDATE CASCADE,

    FOREIGN KEY(vendor_id) REFERENCES vendor(id)
    ON DELETE SET NULL ON UPDATE CASCADE
);



CREATE TABLE payment(
    id BIGINT PRIMARY KEY AUTO_INCREMENT,
    payment_method VARCHAR(20),
    amount DECIMAL(10,2),
    payment_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    payment_status VARCHAR(20),
    order_id BIGINT,
    subscription_id BIGINT,

    FOREIGN KEY(order_id) REFERENCES order_data(id)
    ON DELETE SET NULL ON UPDATE CASCADE,

    FOREIGN KEY(subscription_id) REFERENCES subscription(id)
    ON DELETE SET NULL ON UPDATE CASCADE
);



-- PUSHING SOME DUMMY DATAS
INSERT INTO subscription (plan_name, price, duration, features) VALUES 
('Basic', 500.00, '720:00:00', 'Up to 10 products, basic support'),
('Pro', 1500.00, '720:00:00', 'Up to 100 products, priority support'),
('Enterprise', 5000.00, '720:00:00', 'Unlimited products, dedicated manager');

INSERT INTO customer (customer_name, email, phone_no, address) VALUES 
('Karim Uddin', 'karim@example.com', '01811111111', 'Chittagong, Bangladesh'),
('Old Customer', 'oldcustomer@gmail.com', '01900000000', 'Sylhet, Bangladesh'),
('Nusrat Jahan', 'nusrat@example.com', '01522222222', 'Dhaka, Bangladesh');

INSERT INTO vendor (vendor_name, contact_person, email, phone_no, address, subscription_id) VALUES 
('FashionHub', 'Anika Ahmed', 'contact@fashionhub.com', '01344444444', 'Gazipur, Bangladesh', 2);


INSERT INTO category (category_name, description) VALUES 
('Electronics', 'Gadgets, computers, and home appliances'),
('Fashion', 'Clothing, shoes, and accessories');

INSERT INTO product (product_name, description, price, stock_quantity, is_active, vendor_id) VALUES 
('Smartphone', 'Latest 5G smartphone', 25000.00, 20, TRUE, 1),
('T-Shirt', '100% Cotton Crew Neck', 500.00, 50, TRUE, 1);


-- Order for Karim Uddin
INSERT INTO order_data (total_amount, order_status, customer_id) VALUES 
(75500.00, 'Processing', 1);


-- Order Items (Tshirt from vendor 1)
INSERT INTO order_item (order_id, product_id, vendor_id, quantity, unit_price, subtotal) VALUES 
(1, 6, 1, 1, 500.00, 500.00);

-- Payment for Order ID 1
INSERT INTO payment (payment_method, amount, payment_status, order_id) VALUES 
('Bkash', 75500.00, 'Completed', 1);

SELECT * FROM product;

SELECT * FROM order_data;



-- PART C DML

-- subscription_id set to 1 for basic plan
INSERT INTO vendor(vendor_name, contact_person, email, phone_no, address, subscription_id)
VALUES ('SmartTech Ltd', 'Rahim Khan', 'rahim@smarttech.com', '017XXXXXXXX', 'Dhaka, Bangladesh', 1);

-- vendor id 2 for SmartTech Ltd
INSERT INTO product(product_name, description, price, stock_quantity, is_active, vendor_id) VALUES
('Laptop', 'Asus Zephyrus G14', 75000, 10, TRUE, 2);

INSERT INTO order_item (order_id, product_id, vendor_id, quantity, unit_price, subtotal) VALUES 
(1, 7, 2, 1, 75000.00, 75000.00);

-- updating laptop stock to 15
UPDATE product SET stock_quantity = 15 WHERE product_name='Laptop';

-- deleting old customer
DELETE FROM customer WHERE email='oldcustomer@gmail.com';





-- PART D DQL

--display vendor with subsciption name and price
SELECT 
    v.vendor_name, 
    s.plan_name, 
    s.price AS plan_price
FROM vendor v
LEFT JOIN subscription s ON v.subscription_id = s.id;

--products under electronics category
SELECT 
    p.product_name, 
    p.price, 
    p.stock_quantity
FROM product p
LEFT JOIN product_category pc ON p.id = pc.product_id
LEFT JOIN category c ON pc.category_id = c.id
WHERE c.category_name = 'Electronics';

-- orders for karim uddin
SELECT 
    o.id AS order_id, 
    o.order_date, 
    o.total_amount, 
    o.order_status
FROM order_data o
JOIN customer c ON o.customer_id = c.id
WHERE c.customer_name = 'Karim Uddin';

-- payment details for order_id = 1
SELECT 
    payment_method, 
    amount, 
    payment_status
FROM payment
WHERE order_id = 1;

-- 5 best selling products
SELECT 
    p.product_name, 
    SUM(oi.quantity) AS total_quantity_sold
FROM order_item oi
LEFT JOIN product p ON oi.product_id = p.id
GROUP BY p.id, p.product_name
ORDER BY total_quantity_sold DESC
LIMIT 5;