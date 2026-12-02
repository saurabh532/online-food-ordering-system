-- Online Food Ordering and Delivery System (2019 academic project)
-- Reconstructed base schema from the original JSP queries.
-- MySQL 8.4; run this before hotel_workflow.sql.
-- No credentials or personal records are included.
-- Existing tables and records are not dropped or overwritten.

CREATE DATABASE IF NOT EXISTS takeaway;
USE takeaway;

CREATE TABLE IF NOT EXISTS customer (
    cust_id INT PRIMARY KEY,
    name VARCHAR(100),
    address VARCHAR(255),
    phone_no VARCHAR(15),
    username VARCHAR(50) UNIQUE,
    password VARCHAR(255)
);

CREATE TABLE IF NOT EXISTS login (
    username VARCHAR(50) PRIMARY KEY,
    password VARCHAR(255)
);

CREATE TABLE IF NOT EXISTS admin_login (
    admin_name VARCHAR(50) PRIMARY KEY,
    password VARCHAR(255)
);

CREATE TABLE IF NOT EXISTS delivery (
    db_id INT PRIMARY KEY,
    name VARCHAR(100),
    address VARCHAR(255),
    phone_no VARCHAR(15),
    username VARCHAR(50) UNIQUE,
    password VARCHAR(255)
);

CREATE TABLE IF NOT EXISTS dlogin (
    username VARCHAR(50) PRIMARY KEY,
    password VARCHAR(255)
);

CREATE TABLE IF NOT EXISTS menu (
    item_id INT PRIMARY KEY,
    item_name VARCHAR(100),
    item_amt INT
);

CREATE TABLE IF NOT EXISTS orders (
    order_id INT PRIMARY KEY,
    item_id INT,
    item_name VARCHAR(100),
    item_amt INT,
    quantity INT,
    total_amt INT,
    cust_id INT
);
