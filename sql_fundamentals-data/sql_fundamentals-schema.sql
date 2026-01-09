-- =========================================
-- 1. Create Database (Schema)
-- =========================================

-- Create a new database for SQL fundamentals
CREATE DATABASE sql_fundamentals;

-- Select the database to work on
USE sql_fundamentals;


-- =========================================
-- 2. Create Tables
-- We will create 3 tables:
-- Customers, Orders, Payments
-- =========================================


-- =========================================
-- Customers Table
-- Stores customer personal information
-- =========================================
CREATE TABLE Customers (
    customer_id INT AUTO_INCREMENT PRIMARY KEY, -- Unique customer ID
    name VARCHAR(50),                            -- Customer name
    city VARCHAR(50),                            -- City where customer lives
    age INT,                                     -- Customer age
    phone VARCHAR(20),                           -- Phone number (can be NULL)
    signup_date DATE,                            -- Registration date
    active BOOLEAN                               -- Is the customer active? (1 = Yes, 0 = No)
);


-- =========================================
-- Orders Table
-- Stores customer order information
-- Each order belongs to one customer
-- =========================================
CREATE TABLE Orders (
    order_id INT AUTO_INCREMENT PRIMARY KEY,     -- Unique order ID
    customer_id INT,                             -- Reference to Customers table
    order_date DATE,                             -- Date of the order
    amount DECIMAL(10,2),                        -- Order amount
    FOREIGN KEY (customer_id) 
        REFERENCES Customers(customer_id)        -- Connect Orders to Customers
);


-- =========================================
-- Payments Table
-- Stores payment information
-- Each payment belongs to one customer
-- =========================================
CREATE TABLE Payments (
    payment_id INT AUTO_INCREMENT PRIMARY KEY,   -- Unique payment ID
    customer_id INT,                             -- Reference to Customers table
    payment_date DATE,                           -- Payment date
    amount DECIMAL(10,2),                        -- Payment amount
    FOREIGN KEY (customer_id) 
        REFERENCES Customers(customer_id)        -- Connect Payments to Customers
);






