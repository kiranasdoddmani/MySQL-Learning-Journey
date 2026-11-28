USE SQL_Practice;

CREATE TABLE Employee_Constraints (
    emp_id INT,
    emp_name VARCHAR(50),
    email VARCHAR(100),
    age INT,
    salary DECIMAL(10,2),
    city VARCHAR(50),
    department VARCHAR(50)
);

ALTER TABLE Employee_Constraints
ADD CONSTRAINT pk_key PRIMARY KEY(emp_id);

ALTER TABLE Employee_Constraints
ADD CONSTRAINT unique_email UNIQUE(email);

ALTER TABLE Employee_Constraints
MODIFY COLUMN emp_name VARCHAR(50) NOT NULL;

ALTER TABLE Employee_Constraints
ALTER COLUMN salary SET DEFAULT 50000;

ALTER TABLE Employee_Constraints
ADD CONSTRAINT chk_age 
CHECK (age>=18);

ALTER TABLE Employee_Constraints 
AUTO_INCREMENT=100;

SELECT DISTINCT * FROM Employee_Constraints;

SELECT DISTINCT name FROM Employee_Constraints;