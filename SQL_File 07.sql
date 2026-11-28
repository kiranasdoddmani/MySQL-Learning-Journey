USE SQL_Practice;

CREATE TABLE Department_Join (
    dept_id INT PRIMARY KEY,
    dept_name VARCHAR(50)
);

INSERT INTO Department_Join VALUES
(1, 'CSE'),
(2, 'ECE'),
(3, 'ISE'),
(4, 'MECH'),
(5, 'CIVIL');

CREATE TABLE Student_Join (
    student_id INT PRIMARY KEY,
    student_name VARCHAR(50),
    dept_id INT,
    FOREIGN KEY (dept_id) REFERENCES Department_Join(dept_id)
);

INSERT INTO Student_Join VALUES
(101, 'Kiran', 1),
(102, 'Priya', 2),
(103, 'Rahul', 1),
(104, 'Anu', 3),
(105, 'Ravi', NULL);

-- To use * with UNION and UNION ALL but only when both tables have the same number of columns with compatible data types in corresponding positions
SELECT dept_id,dept_name FROM Department_Join
UNION
SELECT dept_id,student FROM Student_Join;

SELECT dept_id,dept_name FROM Department_Join
UNION ALL
SELECT dept_id,student FROM Student_Join;

-- Joins
-- Inner-Join 
SELECT * FROM Department_Join AS a
INNER JOIN Student_Join AS b
ON a.dept_id=b.dept_id; 

-- Left-Join
SELECT * FROM Department_Join AS a
LEFT JOIN Student_Join AS b
ON a.dept_id=b.dept_id;

-- Right-Join
SELECT * FROM Department_Join AS a
RIGHT JOIN Student_Join AS b
ON a.dept_id=b.dept_id;

-- Full-Join [Right-Join +UNION+ Left-Join] 
SELECT * FROM Department_Join AS a
RIGHT JOIN Student_Join AS b
ON a.dept_id=b.dept_id
UNION
SELECT * FROM Department_Join AS a
LEFT JOIN Student_Join AS b
ON a.dept_id=b.dept_id;

-- Left Exclusive and Right Exclusive Join -> Retrun Only UnMatched Data
SELECT * FROM Department_Join AS a
LEFT JOIN Student_Join AS b
ON a.dept_id=b.dept_id
WHERE b.dept_id IS NULL;

SELECT * FROM Department_Join AS a
RIGHT JOIN Student_Join AS b
ON a.dept_id=b.dept_id
WHERE a.dept_id IS NUll;

-- Self-Join
CREATE TABLE Employee_Self_Join (
    emp_id INT PRIMARY KEY,
    emp_name VARCHAR(50),
    manager_id INT
);

INSERT INTO Employee_Self_Join VALUES
(1, 'Kiran', NULL),
(2, 'Priya', 1),
(3, 'Rahul', 1),
(4, 'Anu', 2),
(5, 'Ravi', 2),
(6, 'Sneha', 3),
(7, 'Arun', 3); 

SELECT a.emp_name AS emp_name,
      b.emp_name AS manager_name
 FROM Employee_Self_Join AS a
 INNER JOIN Employee_Self_Join AS b
 ON a.emp_id=b.manager_id;


SELECT 
a.emp_name AS manager_name,
'Manager' AS role,
b.emp_name AS employee_name,
'Employee' AS employee_role
FROM Employee_Self_Join AS a
INNER JOIN Employee_Self_Join AS b
ON a.emp_id = b.manager_id;

CREATE TABLE Employee_Subquery (
    emp_id INT PRIMARY KEY,
    emp_name VARCHAR(50),
    department VARCHAR(50),
    salary INT,
    city VARCHAR(50)
);

INSERT INTO Employee_Subquery VALUES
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

SELECT * FROM Employee_Subquery; 

-- Display employees whose salary is greater than the average salary of all employees

SELECT salary,emp_name
FROM Employee_Subquery
WHERE salary >(
  SELECT avg(salary) FROM Employee_Subquery
);

-- Display employees who earn more than Priya's salary
SELECT emp_name,salary FROM Employee_Subquery
WHERE salary>(
 SELECT salary FROM Employee_Subquery
 WHERE emp_name='Priya'
);

-- Display employees who work in the same department as Kiran
SELECT emp_name,department FROM Employee_Subquery
WHERE department IN(
SELECT department FROM Employee_Subquery WHERE emp_name='Kirana'
);

-- Views :-Views are Used to Create a Virtual Table to Store Data Temporarly 
CREATE VIEW Employee_View AS 
 SELECT * FROM Employee_Subquery; 
 
SELECT * FROM Employee_View;

CREATE OR REPLACE VIEW Employee_View AS 
 SELECT emp_id,emp_name FROM Employee_Subquery;
 
 DROP VIEW Employee_View;
 
 -- Indexes :- Indexes Helps to Reterive Data Faster From the DataBase
 CREATE INDEX Salary_Index ON Employee_Subquery(salary);
 
 SELECT salary 
 FROM Employee_Subquery 
 WHERE salary=50000;
 
 DROP INDEX Salary_Index ON Employee_Subquery;
 
 --  Creating Multiple-Indexes
 CREATE INDEX Index_Salary_Name ON Employee_Subquery(salary,emp_name);
 
SELECT salary,emp_name 
 FROM Employee_Subquery 
 WHERE salary=45000 AND emp_name='Kiran';
 