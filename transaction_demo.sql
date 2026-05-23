USE BankManagementDB;
GO

-- COMMIT Example
BEGIN TRANSACTION;

UPDATE Accounts
SET Balance = Balance - 5000
WHERE AccountID = 1;

UPDATE Accounts
SET Balance = Balance + 5000
WHERE AccountID = 2;

COMMIT;
GO

-- Check balances after COMMIT
SELECT * FROM Accounts;
GO

-- ROLLBACK Example
BEGIN TRANSACTION;

BEGIN TRY

    UPDATE Accounts
    SET Balance = Balance - 100000
    WHERE AccountID = 3;

    COMMIT;
    PRINT 'Transaction Committed';

END TRY

BEGIN CATCH

    ROLLBACK;
    PRINT 'Transaction Rolled Back';

END CATCH;
GO

-- Check balances after ROLLBACK
SELECT * FROM Accounts;
GO