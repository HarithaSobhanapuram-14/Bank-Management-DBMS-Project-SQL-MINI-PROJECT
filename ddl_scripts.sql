USE BankManagementDB;
GO

CREATE TABLE Branches (
    BranchID INT IDENTITY(1,1) PRIMARY KEY,
    BranchName VARCHAR(100) NOT NULL,
    IFSCCode VARCHAR(20) UNIQUE NOT NULL,
    City VARCHAR(50) NOT NULL
);

CREATE TABLE Customers (
    CustomerID INT IDENTITY(1,1) PRIMARY KEY,
    FullName VARCHAR(100) NOT NULL,
    Email VARCHAR(100) UNIQUE NOT NULL,
    Phone VARCHAR(15) UNIQUE NOT NULL,
    Address VARCHAR(200),
    CreatedDate DATE DEFAULT GETDATE()
);

CREATE TABLE Accounts (
    AccountID INT IDENTITY(1,1) PRIMARY KEY,
    CustomerID INT NOT NULL,
    BranchID INT NOT NULL,
    AccountType VARCHAR(20) NOT NULL CHECK (AccountType IN ('Savings', 'Current')),
    Balance DECIMAL(12,2) NOT NULL CHECK (Balance >= 0),
    AccountStatus VARCHAR(20) DEFAULT 'Active',

    CONSTRAINT FK_Accounts_Customers
    FOREIGN KEY (CustomerID)
    REFERENCES Customers(CustomerID),

    CONSTRAINT FK_Accounts_Branches
    FOREIGN KEY (BranchID)
    REFERENCES Branches(BranchID)
);

CREATE TABLE Transactions (
    TransactionID INT IDENTITY(1,1) PRIMARY KEY,
    FromAccountID INT NULL,
    ToAccountID INT NULL,
    TransactionType VARCHAR(20) NOT NULL,
    Amount DECIMAL(12,2) NOT NULL CHECK (Amount > 0),
    TransactionDate DATETIME DEFAULT GETDATE(),
    Status VARCHAR(20) DEFAULT 'Success',

    FOREIGN KEY (FromAccountID)
    REFERENCES Accounts(AccountID),

    FOREIGN KEY (ToAccountID)
    REFERENCES Accounts(AccountID)
);

CREATE TABLE TransactionAudit (
    AuditID INT IDENTITY(1,1) PRIMARY KEY,
    TransactionID INT,
    ActionType VARCHAR(20),
    ActionDate DATETIME DEFAULT GETDATE(),
    Message VARCHAR(200)
);