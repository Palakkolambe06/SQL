
-- 1.Create a database named CompanyDB. 
create database CompanyDB1;
use CompanyDB1;

-- 2.	Create a table Employees with the following columns: 
-- Employees (EmpID (Integer, Primary Key), EmpName, Salary, JoinDate ) 
create table Employees1(EmpID int primary key, EmpName varchar(50), Salary int, JoinDate date);

select * from Employees1;

-- 3. Create a table Departments with: 
-- Departments (DeptID (Integer, Primary Key), DeptName) 
create table Department1(DeptID int primary key, DeptName varchar(50));

-- 4.	Add a column Email (VARCHAR(100)) to the Employees table. 
alter table Employees1 add Email varchar(100);

select * from Employees1;

-- 5.	Add a column dept_location to the Departments table. 
alter table Department1 add Dept_location varchar(100);

select * from Department1;

-- 6.Add a NOT NULL Constraint to the Phone column 
alter table Employees1 add phone varchar(10) not null;

-- 7.Change the size of the EmpName column from VARCHAR (50) to VARCHAR (100).
Alter table Employees1 modify Empname varchar(100);

-- 8.Drop the primary key Constraint from Departments 
alter table Department1 drop primary key ;

-- 9.Create a foreign key constraint between two tables 
alter table Employees1 add DeptID int;
ALTER TABLE Department1 ADD PRIMARY KEY (DeptID);
Alter table Employees1 add constraint fk_dept foreign key(DeptID) references Department1(DeptID);

-- 10.	Rename the column EmpName to EmployeeName. 
Alter table Employees1 rename column EmpName to EmployeeName;

-- 11.Apply a CHECK constraint on the Age and Salary columns.
alter table Employees1 add column age int;
alter table Employees1 add constraint chk_age check(Age<=50); 

-- 12.	Remove the Phone column from the Employees table. 
alter table Employees1 drop column phone;

-- 13.	Rename the table Employees to EmployeeDetails. 
Alter table Employees1 rename to EmployeesDetails;

-- 14.	Drop the CHECK constraints. 
alter table EmployeesDetails drop check chk_age;

alter table EmployeesDetails drop foreign key fk_dept;

-- 15.	Delete the Departments table permanently. 
drop table Department1;

-- 16.	Drop Database. 
drop database CompanyDB1;
