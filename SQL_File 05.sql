USE SQL_Practice;

CREATE TABLE Product_Alter_Practice (
    product_id INT PRIMARY KEY,
    product_name VARCHAR(50),
    category VARCHAR(50),
    price INT,
    quantity INT,
    city VARCHAR(50)
);

INSERT INTO Product_Alter_Practice VALUES
(1, 'Laptop', 'Electronics', 55000, 10, 'Bangalore'),
(2, 'Mobile', 'Electronics', 25000, 20, 'Mysore'),
(3, 'Chair', 'Furniture', 3000, 15, 'Bangalore'),
(4, 'Table', 'Furniture', 5000, 8, 'Mangalore'),
(5, 'Keyboard', 'Accessories', 1500, 30, 'Mysore'),
(6, 'Mouse', 'Accessories', 800, 40, 'Bangalore');

SELECT * FROM Product_Alter_Practice;

ALTER TABLE Product_Alter_Practice 
ADD COLUMN Email VARCHAR(20) UNIQUE NOT NULL;

ALTER TABLE Product_Alter_Practice DROP COLUMN Email;

-- Rename 
ALTER TABLE Product_Alter_Practice 
RENAME TO Alter_Command; 

SELECT * FROM Product_Alter_Practice; -- it show error Bcz we Rename the table name 
SELECT * FROM Alter_Command;          -- it show table

ALTER TABLE Alter_Command
RENAME TO Product_Alter_Practice; 

-- Modifiy Is Used for Only Changing The DataType and Constraint
ALTER TABLE Product_Alter_Practice 
MODIFY COLUMN category INT NOT NULL;

-- Change Is Used to Change the Name of Column
ALTER TABLE  Product_Alter_Practice 
CHANGE COLUMN category product_category VARCHAR(50) NOT NULL;

-- Alter is Used Only for Default values
ALTER TABLE Product_Alter_Practice 
ALTER COLUMN price SET DEFAULT 10000;

-- Check Constraint 
CREATE TABLE Check_Cons(
 salary INT CHECK(salary>0)
);

-- DISTINCT
SELECT DISTINCT salary FROM Product_Alter_Practice; 