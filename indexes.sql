USE BankManagementDB;
GO

CREATE NONCLUSTERED INDEX IX_Customers_Email
ON Customers(Email);

CREATE NONCLUSTERED INDEX IX_Accounts_CustomerID
ON Accounts(CustomerID);

CREATE NONCLUSTERED INDEX IX_Transactions_Date
ON Transactions(TransactionDate);
GO