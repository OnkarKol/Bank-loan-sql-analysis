# Bank Loan Analysis using SQL

## Project Overview

This project focuses on analyzing banking data to understand customer behavior, loan distribution, transaction patterns, and branch performance. The analysis is performed using SQL by designing a relational database and executing business-driven queries.

The project simulates a real-world banking system with multiple related tables such as customers, accounts, loans, transactions, and branches.

---

## Project Objective

The objective of this project is to:

* Analyze customer demographics and financial behavior
* Evaluate loan distribution and approval patterns
* Understand transaction activity across accounts
* Measure branch performance
* Derive business insights using SQL queries

---

## Database Design

The database is designed using the following tables:

* **customers** → Stores customer details
* **branches** → Stores branch information
* **accounts** → Stores account details linked to customers
* **loans** → Stores loan details for customers
* **transactions** → Stores transaction records

The tables are connected using **primary keys and foreign keys**, forming a relational database structure.

---

## Tools & Technologies Used

* SQL
* MySQL Workbench
* Relational Database Design

---

## Project Structure

```
bank-loan-sql-analysis/

create_tables.sql       → Database schema creation  
insert_data.sql         → Data insertion scripts  
analysis_queries.sql    → SQL queries for analysis  
README.md               → Project documentation  
```

---

## Analysis Performed

The following analysis was performed:

### 1. Data Exploration

* Total number of customers, branches, accounts, loans, and transactions
* Identification of unique categories like account types and loan types

### 2. Customer Analysis

* Average customer income and age
* Customer distribution by city and occupation
* High-value customers based on account balance

### 3. Branch Performance Analysis

* Number of accounts handled by each branch
* Total balance managed by branches
* Regional distribution of branches

### 4. Loan Analysis

* Total loan amount issued
* Loan status distribution (Approved, Pending, Rejected)
* Loan amount analysis by customer and loan type

### 5. Transaction Analysis

* Total transaction volume
* Deposit vs withdrawal analysis
* Account-level transaction activity
* Monthly transaction trends

### 6. Join-Based Analysis

* Customer-wise total account balance
* Loan distribution by city
* Branch-level financial performance

### 7. Advanced SQL Analysis

* Ranking customers by balance
* Top customers based on loan amount
* Cumulative transaction analysis
* Comparison with average loan values
* Percentage distribution of loan types

---

## Sample Query

```sql
SELECT c.customer_name,
SUM(a.balance) AS total_balance
FROM customers c
JOIN accounts a ON c.customer_id = a.customer_id
GROUP BY c.customer_name
ORDER BY total_balance DESC;
```

---

## Key Insights

* A significant portion of loans is concentrated in specific loan types such as home and car loans.
* Customers with higher annual income tend to take larger loan amounts.
* Certain branches handle significantly higher transaction volumes compared to others.
* Deposit transactions are more frequent than withdrawals, indicating strong saving behavior.
* A small group of customers contributes to a large portion of total loan value.
* Loan approval rates vary across loan types, indicating differences in risk levels.

---

## Conclusion

This project demonstrates how SQL can be used to design a relational database and perform meaningful data analysis. By combining multiple tables and applying joins, aggregations, and advanced queries, valuable business insights can be derived from raw data.

---

## Author

**Onkar Kolapkar**

Aspiring Data Analyst

---
