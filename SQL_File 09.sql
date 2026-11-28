USE SQL_Practice;

-- Trigger Which is a Special Kind of Program Which is Used to Excecute the Program Automatically When Specific Events Occurs

CREATE TABLE Employee_Trigger (
    emp_id INT PRIMARY KEY AUTO_INCREMENT,
    emp_name VARCHAR(50) NOT NULL,
    department VARCHAR(50),
    salary INT,
    city VARCHAR(50)
);

INSERT INTO Employee_Trigger
(emp_name, department, salary, city)
VALUES
('Kiran', 'IT', 45000, 'Bangalore'),
('Priya', 'HR', 30000, 'Mysore'),
('Rahul', 'IT', 60000, 'Bangalore'),
('Anu', 'Finance', 35000, 'Mangalore'),
('Ravi', 'HR', 40000, 'Bangalore'),
('Sneha', 'IT', 55000, 'Mysore');

-- 1.Create a trigger named CheckSalary that prevents inserting an employee if salary is less than 10,000
DELIMITER //
CREATE TRIGGER CheckSalary
BEFORE INSERT ON Employee_Trigger
FOR EACH ROW
BEGIN
  IF 
  NEW.salary < 10000 THEN
  SIGNAL SQLSTATE '45000'
  SET MESSAGE_TEXT='Salary Should be Greater Than 10000';
  END IF;
END //
DELIMITER ;

INSERT INTO Employee_Trigger
(emp_name, department, salary, city)
VALUES ('Akash', 'IT', 5000, 'Bangalore');

INSERT INTO Employee_Trigger
(emp_name, department, salary, city)
VALUES ('Akash', 'IT', 25000, 'Bangalore');

-- Procedure For Showing Table 
DELIMITER //
CREATE PROCEDURE Procedure_Trigger()
BEGIN
   SELECT * FROM Employee_Trigger;
END //

DELIMITER ;

CALL Procedure_Trigger();

-- Create a trigger named AfterEmployeeInsert that automatically inserts the newly added employee's ID and name into Employee_Audit

CREATE TABLE Employee_Audit (
    audit_id INT PRIMARY KEY AUTO_INCREMENT,
    emp_id INT,
    action_type VARCHAR(20),
    old_salary INT,
    new_salary INT,
    action_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

DELIMITER //

CREATE TRIGGER AfterEmployeeInsert 
AFTER INSERT ON Employee_Audit
FOR EACH ROW 
BEGIN
   INSERT INTO Employee_Audit 
   (emp_id, action_type) 
   VALUES (NEW.emp_id, 'INSERT');
END //

DELIMITER ;

-- Create a BEFORE UPDATE trigger named CheckSalaryUpdate
 
DELIMITER // 
CREATE TRIGGER CheckSalaryUpdate
BEFORE UPDATE ON Employee_Trigger
FOR EACH ROW 
BEGIN
   IF NEW.salary<10000 THEN
   SIGNAL SQLSTATE '45000'
  SET MESSAGE_TEXT='No Update Bcz Salary is Less Than 10000';
  END IF;
END //

DELIMITER ;

-- Create a trigger named AfterEmployeeDelete.
-- Requirement: Whenever an employee is deleted from Employee_Trigger, automatically copy their details into Employee_Backup

CREATE TABLE Employee_Backup (
    emp_id INT,
    emp_name VARCHAR(50),
    department VARCHAR(50),
    salary INT,
    city VARCHAR(50),
    deleted_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

DELIMITER //
CREATE TRIGGER AfterEmployeeDelete
AFTER DELETE ON Employee_Trigger
FOR EACH ROW
BEGIN
  INSERT INTO Employee_Backup
  (emp_id, emp_name, department, salary, city)
  VALUES (OLD.emp_id,OLD.emp_name,OLD.department,OLD.salary,OLD.city);
END //
DELIMITER ;

-- Create a trigger named SalaryUpdateLog on Employee_Trigger
-- Requirements:
-- 1. It should execute AFTER UPDATE.
-- 2. When an employee's salary is updated, insert a record into Employee_Audit.
-- 3. Store:
--    - emp_id
--    - action_type as 'UPDATE'
--    - old_salary
--    - new_salary

DELIMITER //
CREATE TRIGGER SalaryUpdateLog
AFTER  UPDATE ON Employee_Trigger
FOR EACH ROW
BEGIN
   INSERT INTO Employee_Audit (emp_id,action_type,old_salary,new_salary) VALUES
   (NEW.emp_id,'UPDATE',OLD.salary,NEW.salary);
END //

DELIMITER ;
