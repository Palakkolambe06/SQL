DROP DATABASE IF EXISTS CompanyDB;

-- Q1. Create a database named CompanyDB.
CREATE DATABASE CompanyDB;

USE CompanyDB;

-- Q2. Create Employees table.
CREATE TABLE Employees (EmpID INT PRIMARY KEY, EmpName VARCHAR(50), Salary DECIMAL(10,2), JoinDate DATE);

-- Q3. Create Departments table.
CREATE TABLE Departments (DeptID INT PRIMARY KEY, DeptName VARCHAR(100));

-- Q4. Add Email column to Employees.
ALTER TABLE Employees ADD Email VARCHAR(100);

-- Q5. Add dept_location column to Departments.
ALTER TABLE Departments ADD dept_location VARCHAR(100);

-- Q6. Add NOT NULL constraint to Phone column.
ALTER TABLE Employees ADD Phone VARCHAR(15) NOT NULL;

-- Q7. Change EmpName size from VARCHAR(50) to VARCHAR(100).
ALTER TABLE Employees MODIFY EmpName VARCHAR(100);

-- Q8. Drop primary key constraint from Departments.
ALTER TABLE Departments DROP PRIMARY KEY;

-- Q9. Create a foreign key constraint between two tables.
ALTER TABLE Employees ADD DeptID INT;
ALTER TABLE Departments ADD CONSTRAINT uq_deptid UNIQUE (DeptID);
ALTER TABLE Employees ADD CONSTRAINT fk_department FOREIGN KEY (DeptID) REFERENCES Departments(DeptID);

-- Q10. Rename EmpName to EmployeeName.
ALTER TABLE Employees CHANGE EmpName EmployeeName VARCHAR(100);

-- Q11. Apply CHECK constraints on Age and Salary.
ALTER TABLE Employees ADD Age INT;
ALTER TABLE Employees ADD CONSTRAINT chk_age CHECK (Age >= 18);
ALTER TABLE Employees ADD CONSTRAINT chk_salary CHECK (Salary > 0);

-- Q12. Remove Phone column from Employees.
ALTER TABLE Employees DROP COLUMN Phone;

-- Q13. Rename Employees table to EmployeeDetails.
RENAME TABLE Employees TO EmployeeDetails;

-- Q14. Drop CHECK constraints.
ALTER TABLE EmployeeDetails DROP CHECK chk_age;
ALTER TABLE EmployeeDetails DROP CHECK chk_salary;

-- Q15. Delete Departments table permanently.
ALTER TABLE EmployeeDetails DROP FOREIGN KEY fk_department;
DROP TABLE Departments;

-- Q16. Drop the database.
DROP DATABASE CompanyDB;