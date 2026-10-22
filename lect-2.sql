
-- ==========================================
-- PART 1: DML COMMANDS
-- ==========================================

CREATE DATABASE IF NOT EXISTS collage;
USE collage;

DROP TABLE IF EXISTS Employees;

CREATE TABLE Employees (
    EmpID INT,
    FirstName VARCHAR(50),
    LastName VARCHAR(50),
    EmpAge INT,
    EmpZone VARCHAR(20)
);

-- Display table structure
DESC Employees;

-- Insert one row
INSERT INTO Employees
VALUES (1, 'Rita', 'Zade', 20, 'West');

-- Insert multiple rows
INSERT INTO Employees
    (EmpID, FirstName, LastName, EmpAge, EmpZone)
VALUES
    (2, 'Rashi', 'Joshi', 22, 'North'),
    (3, 'Ram', 'Joshi', 24, 'North'),
    (4, 'Ram', NULL, 25, NULL),
    (5, 'Geeta', 'Rao', NULL, NULL),
    (6, NULL, 'Garg', NULL, NULL);

SELECT * FROM Employees;

SHOW TABLES;

-- Update one field
UPDATE Employees
SET FirstName = 'Sita'
WHERE EmpAge = 24;

SELECT * FROM Employees;

-- Update multiple fields
UPDATE Employees
SET LastName = 'Sharma', EmpZone = 'South'
WHERE EmpID = 3;

SELECT * FROM Employees;

UPDATE Employees
SET FirstName = 'Mahima',
    EmpAge = 23,
    EmpZone = 'South'
WHERE EmpID = 6;

SELECT * FROM Employees;

-- Delete rows with EmpID 2
DELETE FROM Employees
WHERE EmpID = 2;

SELECT * FROM Employees;

-- TRUNCATE removes all rows
-- Uncomment only when you want to empty the table.
-- TRUNCATE TABLE Employees;
-- SELECT * FROM Employees;


-- ==========================================
-- PART 2: NOT NULL CONSTRAINT
-- ==========================================

CREATE DATABASE IF NOT EXISTS company_db;
USE company_db;

DROP TABLE IF EXISTS Employees;

CREATE TABLE Employees (
    EmpID INT NOT NULL,
    FirstName VARCHAR(50),
    LastName VARCHAR(50),
    EmpAge INT
);

INSERT INTO Employees
VALUES (23, 'Riya', 'Rao', 20);

SELECT * FROM Employees;
DESC Employees;

-- This would give an error because EmpID is NOT NULL:
-- INSERT INTO Employees VALUES (NULL, 'Riya', 'Rao', 20);


-- ==========================================
-- PART 3: UNIQUE CONSTRAINT
-- ==========================================

DROP TABLE IF EXISTS Employee1;

CREATE TABLE Employee1 (
    EmpID INT NOT NULL,
    FirstName VARCHAR(50),
    LastName VARCHAR(50),
    EmpAge INT,
    UNIQUE (EmpID)
);

INSERT INTO Employee1
VALUES
    (1, 'Ravi', 'Kumar', 22),
    (2, 'Ravi', 'Kumar', 23);

SELECT * FROM Employee1;
DESC Employee1;

-- This would give an error because EmpID 1 already exists:
-- INSERT INTO Employee1 VALUES (1, 'Amit', 'Patel', 25);


-- ==========================================
-- PART 4: CHECK CONSTRAINT
-- ==========================================

DROP TABLE IF EXISTS Employee2;

CREATE TABLE Employee2 (
    EmpID INT,
    FirstName VARCHAR(50),
    LastName VARCHAR(50),
    EmpAge INT,
    CHECK (EmpAge > 20)
);

-- Age 15 would violate the CHECK constraint.
-- INSERT INTO Employee2
-- VALUES (1, 'Geeta', 'Kumari', 15);

INSERT INTO Employee2
VALUES (1, 'Ravi', 'Kumar', 22);

SELECT * FROM Employee2;

-- Add Salary column
ALTER TABLE Employee2
ADD COLUMN Salary INT;

-- Add another CHECK constraint
ALTER TABLE Employee2
ADD CONSTRAINT chk_salary
CHECK (Salary >= 5000);

UPDATE Employee2
SET Salary = 20000;

SELECT * FROM Employee2;
DESC Employee2;


-- ==========================================
-- PART 5: PRIMARY KEY AND MULTIPLE-COLUMN CHECK
-- ==========================================

DROP TABLE IF EXISTS Employee3;

CREATE TABLE Employee3 (
    EmpID INT PRIMARY KEY,
    FirstName VARCHAR(50),
    LastName VARCHAR(50),
    EmpAge INT
);

ALTER TABLE Employee3
ADD COLUMN Salary INT;

-- Both conditions must be satisfied
ALTER TABLE Employee3
ADD CONSTRAINT chk_emp_salary
CHECK (EmpAge > 20 AND Salary >= 5000);

-- Valid record
INSERT INTO Employee3
VALUES (1, 'Ram', 'Kumar', 25, 10000);

-- Invalid record: age is below 21 and salary is below 5000.
-- INSERT INTO Employee3
-- VALUES (2, 'Geet', 'Gore', 19, 4000);

SELECT * FROM Employee3;
DESC Employee3;

-- Remove the CHECK constraint using its correct name
ALTER TABLE Employee3
DROP CHECK chk_emp_salary;

-- This insert is valid after removing the CHECK constraint
INSERT INTO Employee3
VALUES (2, 'Anushka', 'Naik', 19, 4000);

SELECT * FROM Employee3;
SHOW CREATE TABLE Employee3;


-- ==========================================
-- PART 6: DEFAULT CONSTRAINT
-- ==========================================

DROP TABLE IF EXISTS Employee4;

CREATE TABLE Employee4 (
    EmpID INT NOT NULL,
    FirstName VARCHAR(50),
    LastName VARCHAR(50),
    EmpDept VARCHAR(50) DEFAULT 'Operations'
);

-- EmpDept is omitted, so the default is used
INSERT INTO Employee4 (EmpID, FirstName, LastName)
VALUES
    (1, 'Palak', 'Kolambe'),
    (2, 'Pranav', 'Kolambe');

SELECT * FROM Employee4;
DESC Employee4;
