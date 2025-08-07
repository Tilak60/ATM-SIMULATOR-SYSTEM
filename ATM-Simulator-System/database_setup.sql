-- ATM Simulator System Database Setup
-- Run this script in MySQL to create the required database and tables

CREATE DATABASE IF NOT EXISTS bankmanagementsystem;
USE bankmanagementsystem;

-- Table for user signup information (Page 1)
CREATE TABLE IF NOT EXISTS signup (
    formno VARCHAR(20) PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    fname VARCHAR(100) NOT NULL,
    dob VARCHAR(20) NOT NULL,
    gender VARCHAR(20) NOT NULL,
    email VARCHAR(100) NOT NULL,
    marital VARCHAR(20) NOT NULL,
    address VARCHAR(200) NOT NULL,
    city VARCHAR(50) NOT NULL,
    pincode VARCHAR(10) NOT NULL,
    state VARCHAR(50) NOT NULL
);

-- Table for additional signup information (Page 2)
CREATE TABLE IF NOT EXISTS signuptwo (
    formno VARCHAR(20) PRIMARY KEY,
    religion VARCHAR(50),
    category VARCHAR(50),
    income VARCHAR(50),
    education VARCHAR(100),
    occupation VARCHAR(100),
    panno VARCHAR(20),
    aadharno VARCHAR(20),
    seniorcitizen VARCHAR(10),
    existingaccount VARCHAR(10),
    FOREIGN KEY (formno) REFERENCES signup(formno)
);

-- Table for account details (Page 3)
CREATE TABLE IF NOT EXISTS signupthree (
    formno VARCHAR(20) PRIMARY KEY,
    accounttype VARCHAR(50),
    cardno VARCHAR(20) UNIQUE NOT NULL,
    pinno VARCHAR(10) NOT NULL,
    facility VARCHAR(200),
    FOREIGN KEY (formno) REFERENCES signup(formno)
);

-- Table for login credentials
CREATE TABLE IF NOT EXISTS login (
    formno VARCHAR(20),
    cardno VARCHAR(20) PRIMARY KEY,
    pin VARCHAR(10) NOT NULL,
    FOREIGN KEY (formno) REFERENCES signup(formno)
);

-- Table for transactions
CREATE TABLE IF NOT EXISTS bank (
    pin VARCHAR(10),
    date VARCHAR(50),
    type VARCHAR(20),
    amount VARCHAR(20),
    INDEX idx_pin (pin)
);

-- Sample data for testing
INSERT INTO signup VALUES 
('1000', 'Test User', 'Test Father', '01-01-1990', 'Male', 'test@email.com', 'Single', '123 Test St', 'Test City', '12345', 'Test State');

INSERT INTO signuptwo VALUES 
('1000', 'Hindu', 'General', '2-5 Lakh', 'Graduate', 'Service', 'ABCDE1234F', '123456789012', 'No', 'No');

INSERT INTO signupthree VALUES 
('1000', 'Savings Account', '1234567890123456', '1234', 'ATM Card');

INSERT INTO login VALUES 
('1000', '1234567890123456', '1234');

INSERT INTO bank VALUES 
('1234', '2025-08-07', 'Deposit', '5000'),
('1234', '2025-08-07', 'Withdrawl', '1000');

-- Show tables created
SHOW TABLES;
