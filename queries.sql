USE BankManagementDB;
GO

-- 1. Display all customers
SELECT * FROM Customers;

-- 2. Customers from Vijayawada
SELECT * FROM Customers
WHERE Address = 'Vijayawada';

-- 3. Accounts with balance greater than 30000
SELECT * FROM Accounts
WHERE Balance > 30000;

-- 4. Total balance by account type
SELECT AccountType, SUM(Balance) AS TotalBalance
FROM Accounts
GROUP BY AccountType;

-- 5. Account types having total balance greater than 50000
SELECT AccountType, SUM(Balance) AS TotalBalance
FROM Accounts
GROUP BY AccountType
HAVING SUM(Balance) > 50000;

-- 6. Order accounts by highest balance
SELECT * FROM Accounts
ORDER BY Balance DESC;

-- INNER JOIN
SELECT c.FullName, a.AccountType, a.Balance
FROM Customers c
INNER JOIN Accounts a
ON c.CustomerID = a.CustomerID;

-- LEFT JOIN
SELECT c.FullName, a.AccountID, a.Balance
FROM Customers c
LEFT JOIN Accounts a
ON c.CustomerID = a.CustomerID;

-- RIGHT JOIN
SELECT c.FullName, a.AccountID, a.Balance
FROM Customers c
RIGHT JOIN Accounts a
ON c.CustomerID = a.CustomerID;

-- FULL JOIN
SELECT c.FullName, a.AccountID, a.Balance
FROM Customers c
FULL JOIN Accounts a
ON c.CustomerID = a.CustomerID;