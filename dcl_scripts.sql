USE BankManagementDB;
GO

CREATE LOGIN BankUserLogin WITH PASSWORD = 'Bank@12345';
GO

CREATE USER BankUser FOR LOGIN BankUserLogin;
GO

GRANT SELECT ON Customers TO BankUser;
GRANT SELECT ON Accounts TO BankUser;
GO

REVOKE SELECT ON Accounts FROM BankUser;
GO