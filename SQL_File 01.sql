CREATE DATABASE SQL_Practice;
CREATE DATABASE IF NOT EXISTS SQL_Practice;
USE SQL_Practice;

CREATE TABLE Student( 
      id INT PRIMARY KEY AUTO_INCREMENT,
      name VARCHAR(50) NOT NULL,
      email VARCHAR(50) ,
      city VARCHAR(50),
      marks INT,
      age INT );
      
ALTER TABLE Student 
ADD CONSTRAINT unique_email UNIQUE(email);  

ALTER TABLE Student DROP INDEX unique_email;  -- Droping UniqueKey     
      
ALTER TABLE Student AUTO_INCREMENT=100; -- It sets the next automatically generated ID to 100   
      
 INSERT INTO Student (name, email, city, marks, age)
VALUES
('Kirana', 'kirana@gmail.com', 'Bangalore', 85, 22),
('Rahul', 'rahul@gmail.com', 'Mysore', 70, 21),
('Priya', 'priya@gmail.com', 'Bangalore', 92, 22),
('Anu', 'anu@gmail.com', 'Udupi', 65, 20),
('Arun', 'arun@gmail.com', 'Mangalore', 78, 23),
('Sneha', 'sneha@gmail.com', 'Mysore', 88, 21),
('Pooja', 'pooja@gmail.com', 'Bangalore', 95, 22),
('Vijay', 'vijay@gmail.com', 'Hubli', 55, 24),
('Rohan', 'rohan@gmail.com', 'Udupi', 72, 20),
('Divya', 'divya@gmail.com', 'Mangalore', 90, 23);

SELECT * FROM Student; 

DROP DATABASE IF EXISTS SQL_Practice;
DROP TABLE IF EXISTS Student;

SHOW DATABASES;
SHOW TABLES;

CREATE TABLE Department (
    dept_id INT ,
    dept_name VARCHAR(50)
);

ALTER TABLE Department 
ADD CONSTRAINT primary_key
 PRIMARY KEY(dept_id);
 
 ALTER TABLE Department 
 DROP PRIMARY KEY;

CREATE TABLE Employee (
    emp_id INT PRIMARY KEY,
    emp_name VARCHAR(50),
    salary INT,
    dept_id INT
);

ALTER TABLE Employee
ADD CONSTRAINT fk_key
FOREIGN KEY (dept_id)
REFERENCES Department(dept_id);

ALTER TABLE Employee 
DROP FOREIGN KEY fk_key;

ALTER TABLE Employee
ADD CONSTRAINT fk_key
FOREIGN KEY (dept_id)
REFERENCES Department(dept_id)
ON UPDATE CASCADE
ON DELETE CASCADE;

INSERT INTO Department (dept_id, dept_name)
VALUES
(1, 'CSE'),
(2, 'ECE'),
(3, 'ISE'),
(4, 'MECH'),
(5, 'CIVIL');

INSERT INTO Employee (emp_id, emp_name, salary, dept_id)
VALUES
(101, 'Kirana', 30000, 1),
(102, 'Rahul', 25000, 2),
(103, 'Priya', 35000, 1),
(104, 'Anu', 28000, 3),
(105, 'Arun', 32000, 4),
(106, 'Sneha', 40000, 2),
(107, 'Pooja', 29000, 5),
(108, 'Vijay', 45000, 3);

SELECT * FROM Department;
SELECT * FROM Employee;

-- If We Want to Delete/Drop the Primary-Key,Foriegn-Key and Unique-Key Then We Use Alter-Command  
-- If we Set Auto_Increment We Also use Alter-Command
