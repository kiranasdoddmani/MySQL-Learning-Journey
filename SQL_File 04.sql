USE SQL_Practice;

CREATE TABLE Employee_Group_Practice (
    emp_id INT PRIMARY KEY,
    emp_name VARCHAR(50),
    department VARCHAR(50),
    salary INT,
    city VARCHAR(50)
);

INSERT INTO Employee_Group_Practice VALUES
(1, 'Kiran', 'IT', 45000, 'Bangalore'),
(2, 'Priya', 'HR', 30000, 'Mysore'),
(3, 'Rahul', 'IT', 60000, 'Bangalore'),
(4, 'Anu', 'Finance', 35000, 'Mangalore'),
(5, 'Ravi', 'HR', 40000, 'Bangalore'),
(6, 'Sneha', 'IT', 55000, 'Mysore'),
(7, 'Arun', 'Finance', 25000, 'Bangalore'),
(8, 'Pooja', 'HR', 50000, 'Mysore'),
(9, 'Manoj', 'Finance', 45000, 'Mangalore'),
(10, 'Divya', 'IT', 65000, 'Bangalore');

SELECT city FROM Employee_Group_Practice
GROUP BY city; 

-- Which is used to Group the Similar Data and Generally Group Clause Used With Some Aggregate Functions 
SELECT city, avg(salary) as Avg_Salary 
FROM Employee_Group_Practice 
GROUP BY city
ORDER BY city ASC;

SELECT city,avg(salary) as Avg_Salary FROM Employee_Group_Practice 
GROUP BY city
HAVING max(salary)>50000;

-- 2. Display departments having more than 2 employees 
SELECT department,count(emp_name) 
FROM Employee_Group_Practice
GROUP BY department
HAVING count(emp_name) >2;

-- 3.Display departments whose minimum salary is less than 30000 
SELECT department,min(salary) as Min_Salary
FROM Employee_Group_Practice 
GROUP BY department
HAVING min(salary)>30000;

-- 4.Display departments whose total salary is greater than 100000 
SELECT department,sum(salary) as Total_Salary
FROM Employee_Group_Practice
GROUP BY department 
HAVING sum(salary)>10000
ORDER BY department ASC;

SELECT department,sum(salary) as Total_Salary
FROM Employee_Group_Practice
GROUP BY department WITH ROLLUP;

-- Update
UPDATE Employee_Group_Practice
SET salary=50000
WHERE emp_id=2;

SELECT * FROM Employee_Group_Practice;

-- When SQL_SAFE_UPDATES = 1 is enabled, MySQL restricts UPDATE and DELETE queries that don't use a key-based WHERE condition (or a LIMIT in applicable cases) 
SET SQL_SAFE_UPDATES = 1;

UPDATE Employee_Group_Practice
SET salary=50000
WHERE emp_id=7;

DELETE FROM Employee_Group_Practice
WHERE emp_id=10;

DROP TABLE Employee_Group_Practice;
TRUNCATE TABLE Employee_Group_Practice;

ALTER TABLE Employee_Group_Practice
ADD CONSTRAINT fk_key FOREIGN KEY (salary) 
REFERENCES employee(emp_id)
ON UPDATE CASCADE
ON DELETE CASCADE ;