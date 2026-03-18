-- Section 1 — Data Exploration (Basic Level)
-- Purpose: Understand the dataset before analysis.

-- 1. How many customers exist in the database?
SELECT * FROM customers;
SELECT COUNT(*) FROM customers;

-- 2. How many bank branches are present?
SELECT COUNT(*) FROM branches;

-- 3. What is the total number of accounts created?
SELECT COUNT(*) FROM accounts;

-- 4. What is the total number of loans issued?
SELECT COUNT(*) FROM loans;

-- 5. How many transactions are recorded in the system?
SELECT COUNT(*) AS total_transactions FROM transactions;

-- 6. What are the different types of accounts available?
SELECT DISTINCT(account_type) AS Accounts_types FROM accounts;

-- 7. What are the different loan types offered by the bank?
SELECT * FROM loans;
SELECT DISTINCT(loan_type) AS Loan_Types FROM loans;

# Section 2 — Customer Analysis
# Purpose: Understand customer demographics and behavior.

-- 8. What is the average annual income of customers?
SELECT * FROM customers;
SELECT AVG(annual_income) AS avg_annual_income FROM customers;

-- 9. Which city has the highest number of customers?
SELECT city,COUNT(Customer_id) AS total_customer 
FROM customers
GROUP BY city
ORDER BY total_customer DESC
LIMIT 1;

-- 10. Which occupation appears most frequently among customers?
SELECT occupation, COUNT(*) AS total_customers
FROM customers
GROUP BY occupation
ORDER BY total_customers DESC
LIMIT 1;

-- 11. What is the average age of customers in the dataset?
SELECT AVG(age) AS avg_customer_age
FROM customers;

-- 12. Which customers have the highest account balances?
SELECT * FROM customers;
SELECT * FROM accounts;
SELECT customer_id, balance
FROM accounts
ORDER BY balance DESC
LIMIT 1;

SELECT c.customer_name, a.balance
FROM customers c
JOIN accounts a
ON c.customer_id = a.customer_id
ORDER BY a.balance DESC
LIMIT 1;

# Section 3 — Branch Performance Analysis
# Purpose: Evaluate branch performance.

-- 13. How many accounts are managed by each branch?
select * from accounts;
select * from branches;

SELECT b.branch_name, COUNT(a.account_id) AS total_accounts
FROM accounts a
JOIN branches b
ON a.branch_id = b.branch_id
GROUP BY B.branch_name;

-- 14. Which branch has the highest total account balance?
SELECT b.branch_name, SUM(a.balance) AS total_bal
FROM accounts a
JOIN branches b
ON a.branch_id = b.branch_id
GROUP BY B.branch_name;

-- 15. Which region has the most bank branches?
SELECT region, COUNT(branch_id) AS total_branches 
FROM branches 
GROUP BY region 
ORDER BY total_branches DESC
LIMIT 1;

-- 16. What is the total deposit amount handled by each branch?
SELECT * FROM accounts;
SELECT * FROM branches;

SELECT a.branch_name,SUM(b.balance) AS total_deposite 
FROM branches a
JOIN accounts b
ON a.branch_id = b.branch_id
GROUP BY a.branch_name;

# Section 4 — Loan Analysis
# Purpose: Understand loan distribution and approval patterns.

-- 17. What is the total loan amount issued by the bank?
SELECT * FROM accounts;
SELECT * FROM loans;
SELECT SUM(loan_amount) AS total_loan_amt FROM loans;

-- 18. How many loans are approved, pending, and rejected?
SELECT loan_status, COUNT(loan_id) AS loan_count 
FROM loans
GROUP BY loan_status;

-- 19. Which loan type has the highest average loan amount?
SELECT loan_type, AVG(loan_amount) AS avg_loan_amt 
FROM loans
GROUP BY loan_type 
ORDER BY  avg_loan_amt DESC 
LIMIT 1;

-- 20. Which customers have taken the highest loan amounts?
SELECT customer_id, MAX(loan_amount) AS max_loan_amt 
FROM loans
GROUP BY customer_id
ORDER BY max_loan_amt DESC 
LIMIT 1;

-- 21. What is the average interest rate across all loans?
SELECT loan_amount, AVG(interest_rate) AS avg_inst_rate 
FROM loans
GROUP BY loan_amount;

# Section 5 — Transaction Analysis
# Purpose: Understand banking activity and money flow.

-- 22. What is the total value of all transactions?
SELECT * FROM transactions;
SELECT SUM(amount) AS total_transaction_value FROM transactions;

-- 23. How many deposits and withdrawals occurred?
SELECT transaction_type, COUNT(*) AS total_count 
FROM transactions
GROUP BY transaction_type;

-- 24. Which account has the highest transaction amount?
SELECT account_id,MAX(amount) AS max_amount
FROM transactions
GROUP BY account_id
ORDER BY max_amount DESC 
LIMIT 1;

-- 25. What is the total transaction amount handled by each account?
SELECT account_id, SUM(amount) AS total_Transcation_amt 
FROM transactions
GROUP BY account_id;

-- 26. Which month recorded the highest transaction activity?
SELECT MONTH(transaction_date) AS month,
       COUNT(transaction_id) AS total_transactions
FROM transactions
GROUP BY MONTH(transaction_date)
ORDER BY total_transactions DESC
LIMIT 1;

# Section 6 — JOIN-Based Analysis (Intermediate Level)

-- 27. What is the total account balance held by each customer?
SELECT * FROM customers;
SELECT * FROM accounts;

SELECT c.customer_id,c.customer_name, SUM(a.balance) AS Total_Balance
FROM customers c 
JOIN accounts a 
ON c.customer_id = a.customer_id 
GROUP BY c.customer_id,c.customer_name;

-- 28. Which customers have both an account and a loan?
SELECT DISTINCT c.customer_id,c.customer_name
FROM customers c  
JOIN accounts a  
ON c.customer_id = a.customer_id
JOIN loans l
ON c.customer_id = l.customer_id;

-- 29. What is the total loan amount taken by customers in each city?
SELECT c.customer_name,c.city, SUM(a.loan_amount) AS Total_loan_amount 
FROM customers c 
JOIN loans a 
ON c.Customer_id = a.customer_id 
GROUP BY c.customer_name,c.city;

-- 30. Which branch handles the highest total loan amount?
SELECT b.branch_name,SUM(l.loan_amount) AS Total_loan_amount 
FROM loans l 
JOIN accounts a 
ON l.customer_id = a.customer_id 
JOIN branches b 
ON a.branch_id = b.branch_id 
GROUP BY b.branch_name 
ORDER BY Total_loan_amount DESC 
LIMIT 1;

-- 31. What is the total transaction amount generated by each branch?
SELECT a.branch_name,SUM(b.amount) AS Total_trans_amt 
FROM branches a 
JOIN accounts c 
ON a.branch_id = c.branch_id 
JOIN transactions b
ON b.account_id = c.account_id 
GROUP BY a.branch_name 
ORDER BY Total_trans_amt DESC;

# Section 7 — Advanced Analysis: 

-- 32. Rank customers based on their total account balance.
SELECT customer_id,SUM(balance) AS total_balance,
RANK() OVER (ORDER BY SUM(balance) DESC) AS rankk
FROM accounts
GROUP BY customer_id;

-- 33. Identify the top 5 customers with the highest loan amounts.
SELECT customer_id,SUM(loan_amount) AS total_loan_amount
FROM loans
GROUP BY customer_id
ORDER BY total_loan_amount DESC
LIMIT 5;

-- 34. Calculate the cumulative transaction amount for each account.
SELECT account_id,transaction_date,amount,
SUM(amount) OVER (PARTITION BY account_id ORDER BY transaction_date) AS cumulative_amount
FROM transactions;

-- 35. Identify customers whose loan amount is higher than the average loan amount.
SELECT customer_id,SUM(loan_amount) AS Total_loan_amount 
FROM loans 
GROUP BY customer_id 
HAVING SUM(loan_amount)>(SELECT AVG(loan_amount) FROM loans);

-- 35. Identify customers whose loan amount is higher than the average loan amount.
SELECT loan_type,COUNT(*) AS total_loans,
ROUND(COUNT(*) * 100.0 / SUM(COUNT(*)) OVER (),2) AS percentage_distribution
FROM loans
GROUP BY loan_type;




