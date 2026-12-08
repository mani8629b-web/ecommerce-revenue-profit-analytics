-- E-commerce Sales Analysis | MySQL 8.0+
-- Run order: 01 -> 02 -> 03 -> 04 -> 05
DROP DATABASE IF EXISTS ecommerce_db;
CREATE DATABASE ecommerce_db CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
USE ecommerce_db;

CREATE TABLE customers (
    customer_id   INT           NOT NULL,
    customer_name VARCHAR(60)   NOT NULL,
    city          VARCHAR(40),
    state         VARCHAR(40),
    segment       VARCHAR(20),
    signup_date   DATE,
    PRIMARY KEY (customer_id)
) ENGINE=InnoDB;

CREATE TABLE products (
    product_id   INT           NOT NULL,
    product_name VARCHAR(60)   NOT NULL,
    category     VARCHAR(30),
    sub_category VARCHAR(30),
    unit_cost    DECIMAL(10,2),
    unit_price   DECIMAL(10,2),
    PRIMARY KEY (product_id)
) ENGINE=InnoDB;

CREATE TABLE orders (
    order_id    INT         NOT NULL,
    customer_id INT         NOT NULL,
    order_date  DATE        NOT NULL,
    ship_date   DATE,
    ship_mode   VARCHAR(20),
    status      VARCHAR(15),          -- Delivered / Returned / Cancelled
    PRIMARY KEY (order_id),
    INDEX idx_orders_customer (customer_id),
    INDEX idx_orders_date (order_date),
    CONSTRAINT fk_orders_customer FOREIGN KEY (customer_id) REFERENCES customers (customer_id)
) ENGINE=InnoDB;

CREATE TABLE order_items (
    order_item_id INT NOT NULL,
    order_id      INT NOT NULL,
    product_id    INT NOT NULL,
    quantity      INT NOT NULL,
    discount      DECIMAL(4,2) DEFAULT 0,
    PRIMARY KEY (order_item_id),
    INDEX idx_items_order (order_id),
    INDEX idx_items_product (product_id),
    CONSTRAINT fk_items_order   FOREIGN KEY (order_id)   REFERENCES orders (order_id),
    CONSTRAINT fk_items_product FOREIGN KEY (product_id) REFERENCES products (product_id)
) ENGINE=InnoDB;

SHOW TABLES;
