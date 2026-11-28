USE SQL_Practice;

-- Procedure Like it is Group of SQL Statements Instead of Writing a Query Repeateadly We Use Procedure to Call The Query

-- Syntax:- 
DELIMITER //

CREATE PROCEDURE Procedure_name()
BEGIN
   -- SQL Statements 
END //

DELIMITER ;
-- ------------------------------------------------------------------------------------- 
CREATE TABLE Employee_Procedure (
    emp_id INT PRIMARY KEY AUTO_INCREMENT,
    emp_name VARCHAR(50) NOT NULL,
    department VARCHAR(50),
    salary INT,
    city VARCHAR(50),
    joining_date DATE
);

INSERT INTO Employee_Procedure
(emp_name, department, salary, city, joining_date)
VALUES
('Kiran', 'IT', 45000, 'Bangalore', '2023-01-15'),
('Priya', 'HR', 30000, 'Mysore', '2022-05-20'),
('Rahul', 'IT', 60000, 'Bangalore', '2021-08-10'),
('Anu', 'Finance', 35000, 'Mangalore', '2023-03-12'),
('Ravi', 'HR', 40000, 'Bangalore', '2022-11-05'),
('Sneha', 'IT', 55000, 'Mysore', '2021-06-18'),
('Arun', 'Finance', 25000, 'Bangalore', '2024-02-01'),
('Pooja', 'HR', 50000, 'Mysore', '2020-09-25'),
('Manoj', 'Finance', 45000, 'Mangalore', '2022-07-14'),
('Divya', 'IT', 65000, 'Bangalore', '2020-04-30');



 --  Without Parameter-Passing
 DELIMITER //
CREATE PROCEDURE Procedure_name()
BEGIN
   SELECT * FROM Employee_Procedure;
END //

DELIMITER ;

CALL Procedure_name();

 --  With Parameter-Passing
DELIMITER //

CREATE PROCEDURE GetHighSalaryEmployees(IN Min_Salary INT)
BEGIN
   SELECT * FROM Employee_Procedure
   WHERE salary > Min_Salary;
END //

DELIMITER ;

CALL GetHighSalaryEmployees(30000);

-- Inserting Values
DELIMITER //

CREATE PROCEDURE InsertEmployee(
IN P_name VARCHAR(50),
IN P_Department VARCHAR(50),
IN P_Salary INT,
IN P_City VARCHAR(50)
)
BEGIN
  INSERT INTO Employee_Procedure  (emp_name, department, salary, city)
  VALUES (P_name,P_Department,P_Salary,P_City); 
END //

DELIMITER ;

CALL InsertEmployee('Akash', 'IT', 40000, 'Bangalore');

ALTER TABLE Employee_Procedure 
MODIFY COLUMN joining_date DATE DEFAULT(current_date());
