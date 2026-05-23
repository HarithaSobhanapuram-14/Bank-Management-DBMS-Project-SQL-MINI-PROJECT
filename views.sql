USE BankManagementDB;
GO

-- Scalar Subquery
SELECT FullName
FROM Customers
WHERE CustomerID = (
    SELECT CustomerID
    FROM Accounts
    WHERE Balance = (
        SELECT MAX(Balance)
        FROM Accounts
    )
);

-- Nested Subquery
SELECT *
FROM Accounts
WHERE BranchID IN (
    SELECT BranchID
    FROM Branches
    WHERE City = 'Vijayawada'
);

-- Correlated Subquery
SELECT c.FullName
FROM Customers c
WHERE EXISTS (
    SELECT 1
    FROM Accounts a
    WHERE a.CustomerID = c.CustomerID
    AND a.Balance > 30000
);
GO

-- Drop old views if already exist
DROP VIEW IF EXISTS vw_CustomerAccountDetails;
GO

DROP VIEW IF EXISTS vw_TotalBalanceByBranch;
GO

-- View 1
CREATE VIEW vw_CustomerAccountDetails
AS
SELECT
    c.CustomerID,
    c.FullName,
    c.Email,
    a.AccountID,
    a.AccountType,
    a.Balance,
    b.BranchName,
    b.City
FROM Customers c
JOIN Accounts a
ON c.CustomerID = a.CustomerID
JOIN Branches b
ON a.BranchID = b.BranchID;
GO

-- View 2
CREATE VIEW vw_TotalBalanceByBranch
AS
SELECT
    b.BranchName,
    b.City,
    SUM(a.Balance) AS TotalBranchBalance
FROM Branches b
JOIN Accounts a
ON b.BranchID = a.BranchID
GROUP BY b.BranchName, b.City;
GO

-- View Outputs
SELECT * FROM vw_CustomerAccountDetails;

SELECT * FROM vw_TotalBalanceByBranch;
GO