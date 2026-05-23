USE BankManagementDB;
GO

INSERT INTO Branches (BranchName, IFSCCode, City)
VALUES
('Main Branch', 'BANK0001', 'Vijayawada'),
('City Branch', 'BANK0002', 'Hyderabad'),
('Town Branch', 'BANK0003', 'Chennai');

INSERT INTO Customers (FullName, Email, Phone, Address)
VALUES
('Haritha S', 'haritha@gmail.com', '9876543210', 'Vijayawada'),
('Ravi Kumar', 'ravi@gmail.com', '9876543211', 'Hyderabad'),
('Priya Sharma', 'priya@gmail.com', '9876543212', 'Chennai'),
('Anil Reddy', 'anil@gmail.com', '9876543213', 'Guntur');

INSERT INTO Accounts (CustomerID, BranchID, AccountType, Balance)
VALUES
(1, 1, 'Savings', 50000),
(2, 2, 'Current', 75000),
(3, 3, 'Savings', 30000),
(4, 1, 'Savings', 25000);

INSERT INTO Transactions (FromAccountID, ToAccountID, TransactionType, Amount)
VALUES
(NULL, 1, 'Deposit', 10000),
(1, NULL, 'Withdraw', 5000),
(1, 2, 'Transfer', 15000);