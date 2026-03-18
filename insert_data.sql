# Insert Data.

# Customers:
INSERT INTO customers VALUES
(1,'Rahul Sharma',35,'Mumbai','Engineer',900000),
(2,'Priya Mehta',29,'Delhi','Doctor',1200000),
(3,'Amit Patel',42,'Ahmedabad','Business',1500000),
(4,'Sneha Kapoor',31,'Bangalore','IT',1000000),
(5,'Karan Verma',45,'Chandigarh','Manager',800000);

# Branches:
INSERT INTO branches VALUES
(101,'Mumbai Central','Mumbai','West'),
(102,'Delhi Main','Delhi','North'),
(103,'Bangalore Tech','Bangalore','South'),
(104,'Ahmedabad Branch','Ahmedabad','West');

# Accounts:
INSERT INTO accounts VALUES
(1001,1,101,'Savings',50000),
(1002,2,102,'Current',80000),
(1003,3,104,'Savings',120000),
(1004,4,103,'Savings',70000),
(1005,5,102,'Current',60000);

# Loans:
INSERT INTO loans VALUES
(5001,1,300000,'Home Loan',7.5,'Approved'),
(5002,2,200000,'Car Loan',8.0,'Approved'),
(5003,3,500000,'Business Loan',9.5,'Pending'),
(5004,4,150000,'Personal Loan',10.0,'Approved'),
(5005,5,250000,'Car Loan',8.2,'Rejected');

# Transactions:
INSERT INTO transactions VALUES
(1,1001,'2024-01-10','Deposit',20000),
(2,1002,'2024-01-15','Withdrawal',15000),
(3,1003,'2024-02-10','Deposit',30000),
(4,1004,'2024-02-18','Withdrawal',10000),
(5,1005,'2024-03-05','Deposit',25000);

SELECT * FROM customers;
SELECT * FROM branches;
SELECT * FROM accounts;
SELECT * FROM loans;
SELECT * FROM transactions;
