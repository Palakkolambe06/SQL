-- JOINS --
/* INNER JOIN - Returns records that have matching values in both values.
LEFT(OUTER) JOIN - Returns all the records from teh left table + matched records from the right table.
RIGHT(OUTER) JOIN - Returns all the records from the right table + matched records from the left table.
FULL(OUTER) JOIN - Returns all records when there is a match in either left or right table.
*/
Create database basicjoin ;
use basicjoin ;
CREATE TABLE employees01 (
    emp_id INT,
    emp_name VARCHAR(50)
);

INSERT INTO employees01 (emp_id, emp_name)
VALUES
    (101, 'Raghav'),
    (102, 'Rashi'),
    (103, 'Rohan'),
    (104, 'Mohan');
    
ALTER TABLE employees01
ADD PRIMARY KEY (emp_id);
    
CREATE TABLE Projects01 (
    pname VARCHAR(50),
    emp_id INT,
    FOREIGN KEY (emp_id)
    REFERENCES employees01(emp_id)
);

Desc Projects01;

ALTER TABLE Projects01
ADD project_id INT PRIMARY KEY AUTO_INCREMENT FIRST;

INSERT INTO Projects01 (project_id, pname , emp_id)
VALUES
    (1, 'Project A' , 101),
    (2, 'Project B' , 102),
    (3, 'Project C' , 103 ),
    (4, 'Project D' ,104);
    
INSERT INTO Projects01 (pname, emp_id) VALUES ('Project E', 103);
INSERT INTO Projects01 (pname, emp_id) VALUES ('Project F', NULL);
INSERT INTO Projects01 (pname, emp_id) VALUES ('Project G', NULL);

select * from employees01;

SELECT * FROM employees01
JOIN Projects01
ON employees01.emp_id = Projects01.emp_id;

/* Fetch only employee name and project name */
SELECT e.emp_name, p.pname
FROM Projects01 p
INNER JOIN employees01 e
ON e.emp_id = p.emp_id;

SELECT e.emp_id, e.emp_name, p.pname
FROM employees01 e
INNER JOIN Projects01 p
ON e.emp_id = p.emp_id;

SELECT e.emp_id, e.emp_name, p.pname
FROM employees01 e
LEFT JOIN Projects01 p
ON e.emp_id = p.emp_id;

SELECT e.emp_id, e.emp_name, p.pname
FROM Projects01 p
LEFT JOIN employees01 e
ON e.emp_id = p.emp_id;

SELECT e.emp_id, e.emp_name, p.pname
FROM Projects01 p
right JOIN employees01 e
ON e.emp_id = p.emp_id;

SELECT e.emp_id, e.emp_name, p.pname
FROM employees01 e
RIGHT JOIN Projects01 p
ON e.emp_id = p.emp_id;

INSERT INTO Projects01
VALUES (8, 'Project 8', 101);

select * from employees01;
select * from Projects01;

-- for displaying selected thinmgs we craete objects --
select * from employees01 left join projects01
on employees01.emp_id = projects01.emp_id;

/* full outer join using union  - display all matching and non-matchingf data from both tables.*/
select * from employees01
left join projects01
on employees01.emp_id = projects01.emp_id
union
select * from employees01
right join projects01
on employees01.emp_id = projects01.emp_id;

/* display employee name who has not assign any projects */

SELECT employees01.emp_name, Projects01.pname
FROM employees01
LEFT JOIN Projects01
ON employees01.emp_id = Projects01.emp_id
WHERE Projects01.emp_id IS NULL;








