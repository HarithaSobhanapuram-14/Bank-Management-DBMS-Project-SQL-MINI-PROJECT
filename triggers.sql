USE BankManagementDB;
GO

-- AFTER INSERT Trigger
CREATE TRIGGER trg_AfterTransactionInsert
ON Transactions
AFTER INSERT
AS
BEGIN
    INSERT INTO TransactionAudit
    (
        TransactionID,
        ActionType,
        Message
    )
    SELECT
        TransactionID,
        'INSERT',
        'New transaction inserted successfully'
    FROM inserted;
END;
GO

-- AFTER UPDATE Trigger
CREATE TRIGGER trg_AfterTransactionUpdate
ON Transactions
AFTER UPDATE
AS
BEGIN
    INSERT INTO TransactionAudit
    (
        TransactionID,
        ActionType,
        Message
    )
    SELECT
        TransactionID,
        'UPDATE',
        'Transaction updated successfully'
    FROM inserted;
END;
GO

-- AFTER DELETE Trigger
CREATE TRIGGER trg_AfterTransactionDelete
ON Transactions
AFTER DELETE
AS
BEGIN
    INSERT INTO TransactionAudit
    (
        TransactionID,
        ActionType,
        Message
    )
    SELECT
        TransactionID,
        'DELETE',
        'Transaction deleted successfully'
    FROM deleted;
END;
GO