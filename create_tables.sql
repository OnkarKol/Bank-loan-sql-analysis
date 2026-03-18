# Project Title -- Bank Loan Analysis using SQL.

CREATE DATABASE bank_loan_analysis;

USE bank_loan_analysis;

# Table 1 — Customers
CREATE TABLE customers (
Customer_id INT PRIMARY KEY,
Customer_name VARCHAR(100),
age INT,
city VARCHAR(50),
occupation VARCHAR(50),
annual_income DECIMAL(12,2)); 

# Table 2 — Branches
CREATE TABLE branches (
branch_id INT PRIMARY KEY,
branch_name VARCHAR(100),
city VARCHAR(50),
region VARCHAR(50));

# Table 3 — Accounts
CREATE TABLE accounts (
account_id INT PRIMARY KEY,
customer_id INT,
branch_id INT,
account_type VARCHAR(50),
balance DECIMAL(12,2),
FOREIGN KEY (customer_id) REFERENCES customers(customer_id),
FOREIGN KEY (branch_id) REFERENCES branches(branch_id)
);

# Table 4 — Loans 
CREATE TABLE loans (
loan_id INT PRIMARY KEY,
customer_id INT,
loan_amount DECIMAL(12,2),
loan_type VARCHAR(50),
interest_rate DECIMAL(5,2),
loan_status VARCHAR(50),
FOREIGN KEY (customer_id) REFERENCES customers(customer_id)
);

# Table 5 — Transactions
CREATE TABLE transactions (
transaction_id INT PRIMARY KEY,
account_id INT,
transaction_date DATE,
transaction_type VARCHAR(20),
amount DECIMAL(12,2),
FOREIGN KEY (account_id) REFERENCES accounts(account_id)
);
























