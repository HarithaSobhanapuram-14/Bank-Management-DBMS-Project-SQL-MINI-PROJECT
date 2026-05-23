USE BankManagementDB;
GO

-- Scalar Function
CREATE FUNCTION fn_GetAccountBalance(@AccountID INT)
RETURNS DECIMAL(12,2)
AS
BEGIN
    DECLARE @Balance DECIMAL(12,2);

    SELECT @Balance = Balance
    FROM Accounts
    WHERE AccountID = @AccountID;

    RETURN @Balance;
END;
GO

-- Execute Scalar Function
SELECT dbo.fn_GetAccountBalance(1) AS AccountBalance;
GO

-- Table-Valued Function
CREATE FUNCTION fn_GetCustomerAccounts(@CustomerID INT)
RETURNS TABLE
AS
RETURN
(
    SELECT
        AccountID,
        AccountType,
        Balance,
        AccountStatus
    FROM Accounts
    WHERE CustomerID = @CustomerID
);
GO

-- Execute Table-Valued Function
SELECT *
FROM dbo.fn_GetCustomerAccounts(1);
GO