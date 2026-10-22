
-- Create a fresh database
CREATE DATABASE IF NOT EXISTS employee_practice;
USE employee_practice;

-- Remove the old practice table if it exists
DROP TABLE IF EXISTS employee;

-- Create employee table
CREATE TABLE employee (
    emp_id INT PRIMARY KEY,
    name VARCHAR(50),
    salary DECIMAL(10,2),
    age INT,
    department VARCHAR(50),
    city VARCHAR(50),
    email VARCHAR(100),
    phone VARCHAR(15),
    experience INT
);

-- Insert 8 employee records
INSERT INTO employee
(emp_id, name, salary, age, department, city, email, phone, experience)
VALUES
(1, 'Amit Sharma', 45000, 25, 'IT', 'Pune', 'amit@gmail.com', '9876543210', 2),
(2, 'Priya Patel', 52000, 28, 'HR', 'Mumbai', 'priya@gmail.com', '9876543211', 4),
(3, 'Rahul Verma', 38000, 24, 'Finance', 'Indore', 'rahul@gmail.com', '9876543212', 1),
(4, 'Sneha Joshi', 60000, 30, 'IT', 'Pune', 'sneha@gmail.com', '9876543213', 5),
(5, 'Karan Shah', 42000, 26, 'Marketing', 'Nashik', 'karan@gmail.com', '9876543214', 3),
(6, 'Neha Singh', 55000, 29, 'HR', 'Delhi', 'neha@gmail.com', '9876543215', 6),
(7, 'Rohit Gupta', 48000, 27, 'Finance', 'Jaipur', 'rohit@gmail.com', '9876543216', 2),
(8, 'Pooja Mehta', 65000, 32, 'IT', 'Mumbai', 'pooja@gmail.com', '9876543217', 7);

-- Display all employees
SELECT * FROM employee;

-- 1. Count all employees
SELECT COUNT(*) AS total_employees FROM employee;

-- 2. Count Finance employees
SELECT COUNT(*) AS finance_employees
FROM employee
WHERE department = 'Finance';

-- 3. Minimum experience
SELECT MIN(experience) AS minimum_experience FROM employee;

-- 4. Maximum experience
SELECT MAX(experience) AS maximum_experience FROM employee;

-- 5. Total experience
SELECT SUM(experience) AS total_experience FROM employee;

-- 6. Average experience
SELECT AVG(experience) AS average_experience FROM employee;

-- 7. Total salary
SELECT SUM(salary) AS total_salary FROM employee;

-- 8. Average salary
SELECT AVG(salary) AS average_salary FROM employee;

-- Find the dept wise employee count --
SELECT department, COUNT(*) AS employee_count
FROM employee
GROUP BY department;

ALTER TABLE employee
ADD COLUMN role VARCHAR(50);

UPDATE employee SET role = 'Developer' WHERE emp_id = 1;
UPDATE employee SET role = 'HR Manager' WHERE emp_id = 2;
UPDATE employee SET role = 'Accountant' WHERE emp_id = 3;
UPDATE employee SET role = 'Developer' WHERE emp_id = 4;
UPDATE employee SET role = 'Marketing Executive' WHERE emp_id = 5;
UPDATE employee SET role = 'HR Manager' WHERE emp_id = 6;
UPDATE employee SET role = 'Accountant' WHERE emp_id = 7;
UPDATE employee SET role = 'Tester' WHERE emp_id = 8;


SELECT role, COUNT(*) AS employee_count
FROM employee
GROUP BY role;

ALTER TABLE employee
ADD COLUMN gender VARCHAR(10);

UPDATE employee SET gender = 'Male' WHERE emp_id = 1;
UPDATE employee SET gender = 'Female' WHERE emp_id = 2;
UPDATE employee SET gender = 'Male' WHERE emp_id = 3;
UPDATE employee SET gender = 'Female' WHERE emp_id = 4;
UPDATE employee SET gender = 'Male' WHERE emp_id = 5;
UPDATE employee SET gender = 'Female' WHERE emp_id = 6;
UPDATE employee SET gender = 'Male' WHERE emp_id = 7;
UPDATE employee SET gender = 'Female' WHERE emp_id = 8;

SELECT gender, COUNT(*) AS employee_count
FROM employee
GROUP BY gender;

/* Having clause - each group produced by the GROUP BY clause is evaluated by the HAVING clause, and if the result is true, the row is included in the result set 
the HAVING clasue was added to SQL because the WHERE keyword cannot be used with aggregate function. */
SELECT department, SUM(experience) as total_experience
From Employee group by department
having total_experience >= 3 AND total_experience <= 10;

SELECT role, SUM(experience) as total_experience
From Employee group by role
having total_experience >= 3 AND total_experience <= 10;

SELECT * FROM employee;


/* Fetch department wise employee count using having clause amd sort the data */ 
select department, COUNT(emp_id)
From Employee
group by department 
having count(emp_id) > 2
order by count(emp_id) desc;

SELECT department , SUM(Experience) as total_experience From employee GROUP BY department 
HAVING total_experience >= 10 Or total_experience <= 30;


