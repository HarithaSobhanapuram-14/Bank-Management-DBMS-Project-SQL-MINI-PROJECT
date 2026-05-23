# Bank Management System DBMS Project

## Project Description

The Bank Management System is a database project developed using Microsoft SQL Server to manage customers, bank branches, accounts, financial transactions, and audit logs.

The system ensures secure transaction handling, data integrity, performance optimization, and role-based access control using SQL concepts such as constraints, joins, subqueries, views, indexes, functions, triggers, TCL, and DCL commands.

---

# Technologies Used

- Microsoft SQL Server
- T-SQL
- SQL Server Management Studio (SSMS)
- GitHub
- dbdiagram.io

---

# Features Implemented

## Database Design
- ER Diagram
- Normalization up to BCNF
- Relationship mapping

## DDL Operations
- CREATE
- ALTER
- DROP
- TRUNCATE

## Constraints
- PRIMARY KEY
- FOREIGN KEY
- UNIQUE
- NOT NULL
- CHECK
- DEFAULT

## DML Operations
- INSERT
- UPDATE
- DELETE

## Querying
- SELECT
- WHERE
- GROUP BY
- HAVING
- ORDER BY

## Joins
- INNER JOIN
- LEFT JOIN
- RIGHT JOIN
- FULL JOIN

## Subqueries
- Scalar Subquery
- Nested Subquery
- Correlated Subquery

## Views
- Customer Account Details View
- Total Branch Balance View

## Indexes
- Non-clustered indexes for optimization

## Functions
- Scalar Function
- Table-Valued Function

## Triggers
- AFTER INSERT Trigger
- AFTER UPDATE Trigger
- AFTER DELETE Trigger

## TCL Commands
- COMMIT
- ROLLBACK

## DCL Commands
- GRANT
- REVOKE

---

# Database Tables

1. Customers
2. Branches
3. Accounts
4. Transactions
5. TransactionAudit

---

# Project Folder Structure

```text
Bank-Management-DBMS-Project/
│── README.md
│
├── ERD/
│     └── er_diagram.png
│
├── SQL/
│     ├── ddl_scripts.sql
│     ├── dml_scripts.sql
│     ├── queries.sql
│     ├── views.sql
│     ├── indexes.sql
│     ├── functions.sql
│     ├── triggers.sql
│     ├── transaction_demo.sql
│     └── dcl_scripts.sql
│
├── Documentation/
│     └── normalization_report.txt
│
└── Output/