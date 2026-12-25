/* Create the following tables. (Primary Keys are underlined) 
Employee ( emp_id ,emp_name, City, bdate) 
Investor ( inv_no, inv_name, inv_date, inv_amt, emp_id) 
Create a Primary key constraint on emp_id  in the Employee table and inv_no in the Investor table. 
*/

create database EmployeeInvestor;

use EmployeeInvestor;

create table Employee2 (emp_id int primary key ,emp_name varchar (50) , City varchar (20) , bdate date);

create table Investor ( inv_no int primary key, inv_name varchar(50), inv_date date, inv_amt int , emp_id int, constraint fk_emp foreign key(emp_id) references Employee2(emp_id)); 

-- 3.	Display all the information in the Employee table.  
select * from Employee2;

-- 2.	Insert at least 5 rows into the table.
insert into Employee2 values
(1, 'Priya', 'Indore', '1999-04-13'),
(2, 'Sanjeev', 'bhopal', '1989-02-20'),
(3, 'Ankush', 'Delhi', '1982-01-01'),
(4, 'Palak', 'Indore', '2005-09-06'),
(5, 'Pranav', 'Pune', '2007-08-12');

-- 3.	Display all the information in the Employee table.  
select * from Employee2; 

-- 4.	Add columns ‘Age’ and ‘Salary’ to the Employee table; apply check constraints for (Age<=50 and Salary>=10000). 
alter table Employee2 add Age int;
alter table Employee2 add Salary int;

update Employee2 set age = 27 , Salary = 30000 where emp_id = 1;
update Employee2 set age = 35 , Salary = 450000 where emp_id = 2;
update Employee2 set age = 44 , Salary = 40000 where emp_id = 3;
update Employee2 set age = 21 , Salary = 500000 where emp_id = 4;
update Employee2 set age = 19 , Salary = 100000 where emp_id = 5;

desc Employee2;

select * from Employee2;

alter table Employee2 add constraint chk_age check(age <= 50);
alter table Employee2 add constraint chk_salary check(salary >= 10000);

-- 5.	Add a column ‘Age’ to the Investor table. 
alter table Investor add column Age int;

-- 6.	Change the data type of inv_name from varchar to text in the Investor table 
alter table Investor modify inv_name text;

desc Investor;

-- 7.Change the name of the column/field Emp_id to E_id.
alter table Employee2 rename column Emp_id to E_id;  

-- 8.	Update the city of Emp_id-4 to the current city, Nagpur.  
update Employee2 set city = 'Nagpur' where E_id = 4;

select * from Employee2;

-- 9. Delete one record from the Investor table.
insert into Investor values
(1,'Ashvitha', '2020-06-12', '20000',1,40),
(2,'Tanvi', '2024-09-20', '10000',2,77),
(3,'Riddhi', '2025-05-05', '30000',3,30);

delete from Investor where inv_name = 'Tanvi';

select * from Investor;

-- 10.	Drop the column ‘Age’ from the Investor table. 
alter table Employee2 drop column Age;
alter table Investor drop column Age;

desc Investor;

alter table Investor drop foreign key fk_emp;
select * from Employee2;

-- 15.	Delete all the records using the TRUNCATE command. 
truncate table Employee2;

drop database EmployeeInvestor;