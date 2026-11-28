# MySQL / SQL Practice Notes

Database used: `SQL_Practice`  
Tool: MySQL Workbench

This file collects the SQL topics and examples discussed so far. It is a revision file: run examples one section at a time, and adjust table/column names to match the tables you have created.

---

## 1. Database basics

- **Database:** an organized collection of data.
- **DBMS:** software used to create and manage databases.
- **SQL:** language used to work with relational databases.
- Relationship: SQL is used to communicate with a DBMS, which manages databases.

### Create and select a database

```sql
CREATE DATABASE IF NOT EXISTS SQL_Practice;
USE SQL_Practice;

SHOW DATABASES;
SELECT DATABASE();
```

Avoid running `CREATE DATABASE SQL_Practice;` repeatedly. It gives an error if the database already exists.

---

## 2. Create the Student table and insert dummy data

```sql
CREATE TABLE Student (
    id INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(50) NOT NULL,
    email VARCHAR(50) UNIQUE,
    city VARCHAR(50),
    marks INT,
    age INT
);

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
```

`id` is omitted from the INSERT because `AUTO_INCREMENT` generates it automatically.

### Useful inspection commands

```sql
SHOW TABLES;
DESCRIBE Student;
SELECT * FROM Student;
```

---

## 3. Basic SQL operations

```sql
-- Select particular columns
SELECT name, city FROM Student;

-- Filter rows
SELECT * FROM Student WHERE marks > 80;

-- Sort rows
SELECT * FROM Student ORDER BY marks DESC;
SELECT * FROM Student ORDER BY marks ASC;

-- Limit the number of rows
SELECT * FROM Student LIMIT 5;

-- Skip rows (example: skip first row and return next row)
SELECT * FROM Student LIMIT 5 OFFSET 1;

-- Remove duplicate values from the result
SELECT DISTINCT city FROM Student;

-- Update a row
UPDATE Student
SET city = 'Bengaluru'
WHERE id = 1;

-- Delete selected rows
DELETE FROM Student
WHERE id = 1;
```

Be careful with `UPDATE` and `DELETE`: without a `WHERE` clause, they can affect every row.

---

## 4. Data types and constraints

Common types:
- `INT`: whole numbers.
- `TINYINT`: small whole numbers; commonly used for small numeric values and sometimes Boolean-like values.
- `DECIMAL(10,2)`: exact decimal values, useful for money.
- `VARCHAR(50)`: variable-length text.
- `DATE`: date value.
- `DATETIME`: date and time.

Constraints:
- `PRIMARY KEY`: uniquely identifies each row; cannot be NULL.
- `UNIQUE`: prevents duplicate values.
- `NOT NULL`: value must be provided.
- `DEFAULT`: supplies a value when one is not provided.
- `CHECK`: restricts values according to a condition.
- `FOREIGN KEY`: links a column to a key in another table.
- `AUTO_INCREMENT`: automatically generates a new numeric value.

### Add constraints with ALTER TABLE

```sql
ALTER TABLE Student
ADD CONSTRAINT unique_email UNIQUE (email);

ALTER TABLE Student
MODIFY COLUMN name VARCHAR(50) NOT NULL;

ALTER TABLE Student
ALTER COLUMN city SET DEFAULT 'Bangalore';

ALTER TABLE Student
ADD CONSTRAINT chk_marks CHECK (marks BETWEEN 0 AND 100);
```

The exact support for CHECK enforcement depends on the MySQL version. Use `DESCRIBE Student;` to inspect the table structure.

### ALTER TABLE patterns

```sql
-- Add a column
ALTER TABLE Student ADD COLUMN phone VARCHAR(15);

-- Change a column definition
ALTER TABLE Student MODIFY COLUMN name VARCHAR(100) NOT NULL;

-- Rename a column (MySQL 8+)
ALTER TABLE Student RENAME COLUMN name TO student_name;

-- Drop a column
ALTER TABLE Student DROP COLUMN phone;

-- Drop an index/UNIQUE constraint by its index name
ALTER TABLE Student DROP INDEX unique_email;
```

`MODIFY` changes a column definition. `CHANGE` can change both the column name and its definition.

---

## 5. PRIMARY KEY and FOREIGN KEY — next topic to practise

A primary key uniquely identifies a row in its own table. A foreign key refers to a primary key (or another eligible unique key) in a related table.

Example parent table:

```sql
CREATE TABLE Department (
    dept_id INT PRIMARY KEY,
    dept_name VARCHAR(50) NOT NULL
);

INSERT INTO Department (dept_id, dept_name)
VALUES
(1, 'CSE'),
(2, 'ECE');
```

Example child table:

```sql
CREATE TABLE Student_Department (
    student_id INT PRIMARY KEY,
    student_name VARCHAR(50) NOT NULL,
    dept_id INT,
    CONSTRAINT fk_student_department
        FOREIGN KEY (dept_id)
        REFERENCES Department(dept_id)
        ON UPDATE CASCADE
        ON DELETE CASCADE
);

INSERT INTO Student_Department (student_id, student_name, dept_id)
VALUES
(1, 'Kirana', 1),
(2, 'Rahul', 2);
```

The `dept_id` in `Student_Department` must match an existing `dept_id` in `Department` (or be NULL if the column allows NULL).

- `ON DELETE CASCADE`: deleting a department also deletes its matching child rows.
- `ON UPDATE CASCADE`: changing a referenced department key updates matching child rows.

Important: the `Student` table from Section 2 is a separate practice table and does not have this department foreign key. The example above uses `Student_Department` to avoid mixing the two table designs.

---

## 6. Aggregate functions

```sql
SELECT COUNT(*) AS total_students FROM Student;
SELECT MIN(marks) AS lowest_marks FROM Student;
SELECT MAX(marks) AS highest_marks FROM Student;
SELECT AVG(marks) AS average_marks FROM Student;
SELECT SUM(marks) AS total_marks FROM Student;
```

---

## 7. String and date functions

```sql
SELECT LOWER(name) FROM Student;
SELECT UPPER(name) FROM Student;

SELECT CONCAT(name, ' <', email, '>') AS user_concat
FROM Student;

SELECT CURDATE();

SELECT YEAR('2026-11-27');
SELECT MONTH('2026-11-27');
SELECT DAY('2026-11-27');

SELECT DATEDIFF('2026-12-01', '2026-11-27');

-- Calculate age from a date-of-birth column
SELECT TIMESTAMPDIFF(YEAR, dob, CURDATE()) AS age
FROM Person;
```

The last example assumes a separate `Person` table with a `dob` column.

---

## 8. Numeric functions

```sql
SELECT ROUND(12.678, 2); -- 12.68
SELECT FLOOR(12.9);      -- 12
SELECT CEIL(12.1);       -- 13
```

- `ROUND`: rounds to the requested number of decimal places.
- `FLOOR`: returns the greatest integer less than or equal to the value.
- `CEIL`: returns the smallest integer greater than or equal to the value.

---

## 9. GROUP BY, HAVING and ROLLUP

```sql
-- Count students in each city
SELECT city, COUNT(*) AS total_students
FROM Student
GROUP BY city;

-- Filter groups after grouping
SELECT city, AVG(marks) AS average_marks
FROM Student
GROUP BY city
HAVING AVG(marks) > 75;

-- WHERE filters rows before grouping; HAVING filters groups after grouping
SELECT city, AVG(marks) AS average_marks
FROM Student
WHERE age >= 21
GROUP BY city
HAVING AVG(marks) > 75;

-- Add a grand-total row
SELECT city, COUNT(*) AS total_students
FROM Student
GROUP BY city WITH ROLLUP;
```

---

## 10. Joins

A join combines rows from related tables.

```sql
-- INNER JOIN: only matching rows
SELECT s.student_name, d.dept_name
FROM Student_Department AS s
INNER JOIN Department AS d
    ON s.dept_id = d.dept_id;

-- LEFT JOIN: all rows from left table and matching rows from right
SELECT s.student_name, d.dept_name
FROM Student_Department AS s
LEFT JOIN Department AS d
    ON s.dept_id = d.dept_id;

-- RIGHT JOIN: all rows from right table and matching rows from left
SELECT s.student_name, d.dept_name
FROM Student_Department AS s
RIGHT JOIN Department AS d
    ON s.dept_id = d.dept_id;

-- LEFT exclusive: rows in left table with no match on right
SELECT s.student_name
FROM Student_Department AS s
LEFT JOIN Department AS d
    ON s.dept_id = d.dept_id
WHERE d.dept_id IS NULL;
```

A self join joins a table to itself. Use aliases such as `a` and `b` to distinguish the two copies.

---

## 11. UNION and UNION ALL

The SELECT statements must return the same number of columns with compatible data types.

```sql
SELECT name, 'student' AS role
FROM Student

UNION

SELECT name, 'teacher' AS role
FROM Teacher

ORDER BY name;
```

- `UNION` removes duplicate result rows.
- `UNION ALL` keeps duplicates.

This example assumes a separate `Teacher` table with a `name` column.

---

## 12. Subqueries

A subquery is a query placed inside another query.

```sql
-- Students who scored more than the overall average
SELECT name, marks
FROM Student
WHERE marks > (
    SELECT AVG(marks)
    FROM Student
);
```

---

## 13. Second-highest salary pattern

Assumes an `Employee` table with a `salary` column:

```sql
SELECT (
    SELECT DISTINCT salary
    FROM Employee
    ORDER BY salary DESC
    LIMIT 1 OFFSET 1
) AS SecondHighestSalary;
```

If there is no second distinct salary, the scalar subquery returns `NULL`.

---

## 14. Views

A view is a saved SELECT query that can be queried like a table.

```sql
CREATE VIEW TopStudents AS
SELECT name, city, marks
FROM Student
WHERE marks > 70;

SELECT * FROM TopStudents;

CREATE OR REPLACE VIEW TopStudents AS
SELECT name, city, marks
FROM Student
WHERE marks >= 80;

DROP VIEW TopStudents;
```

`CREATE OR REPLACE VIEW` creates the view if it does not exist or replaces its definition if it already exists.

---

## 15. Stored procedures

A stored procedure is a named group of SQL statements stored in the database.

```sql
DELIMITER //

CREATE PROCEDURE GetStudentsByCity(IN p_city VARCHAR(50))
BEGIN
    SELECT *
    FROM Student
    WHERE city = p_city;
END //

DELIMITER ;

CALL GetStudentsByCity('Bangalore');

DROP PROCEDURE GetStudentsByCity;
```

`IN` passes a value into the procedure. `CALL` executes it. `DELIMITER` temporarily changes the statement-ending delimiter while defining the procedure.

---

## 16. Triggers

A trigger runs automatically when its configured table event occurs.

- INSERT: use `NEW`.
- UPDATE: use both `OLD` and `NEW`.
- DELETE: use `OLD`.
- `FOR EACH ROW` means the trigger runs for each affected row.

Example:

```sql
CREATE TABLE Student_Log (
    log_id INT PRIMARY KEY AUTO_INCREMENT,
    student_id INT,
    action_text VARCHAR(30)
);

DELIMITER //

CREATE TRIGGER after_student_insert
AFTER INSERT ON Student
FOR EACH ROW
BEGIN
    INSERT INTO Student_Log (student_id, action_text)
    VALUES (NEW.id, 'INSERT');
END //

DELIMITER ;
```

The trigger fires automatically when a row is inserted into `Student`; you do not call the trigger manually.

---

## 17. Transactions and ACID

A transaction is a group of database operations treated as one unit.

```sql
START TRANSACTION;

UPDATE Account
SET balance = balance - 500
WHERE account_id = 1;

SAVEPOINT after_debit;

UPDATE Account
SET balance = balance + 500
WHERE account_id = 2;

-- Undo changes after the savepoint:
-- ROLLBACK TO SAVEPOINT after_debit;

-- Confirm the transaction:
COMMIT;

-- Or undo the entire uncommitted transaction:
-- ROLLBACK;
```

This example assumes an `Account` table with `account_id` and `balance` columns. Run either `COMMIT` or `ROLLBACK` as appropriate; do not run both expecting the same transaction to remain open.

ACID:
- **Atomicity:** all operations happen, or none do.
- **Consistency:** rules and constraints remain satisfied.
- **Isolation:** concurrent transactions do not improperly interfere.
- **Durability:** committed changes persist.

`SAVEPOINT` marks a point inside a transaction. `ROLLBACK TO SAVEPOINT` undoes changes made after that point while keeping the earlier transaction work.

---

## 18. Safe updates and indexes

```sql
-- MySQL Workbench safe update setting for the current session
SET SQL_SAFE_UPDATES = 0;

-- Create an index
CREATE INDEX idx_student_city ON Student(city);

-- Multi-column index
CREATE INDEX idx_city_marks ON Student(city, marks);

-- Drop an index
DROP INDEX idx_student_city ON Student;
```

Use safe-update settings carefully. Prefer updating/deleting with a key column in the `WHERE` clause.

---

## 19. Dropping tables and databases

```sql
-- Delete the table and its data
DROP TABLE IF EXISTS Student;

-- Delete all rows but keep the table structure
TRUNCATE TABLE Student;

-- Delete the whole database and all its tables
DROP DATABASE IF EXISTS SQL_Practice;
```

Important:
- `DROP TABLE` removes the table structure and its data.
- `TRUNCATE TABLE` removes all rows but keeps the table.
- `DROP DATABASE` removes the database and all its tables.
- After dropping the database, select or create a database before using `SHOW TABLES`.

---

## 20. Progress checklist

### Practised / discussed
- [x] CREATE DATABASE and USE
- [x] CREATE TABLE and INSERT
- [x] SELECT and basic filtering/sorting
- [x] DROP TABLE and DROP DATABASE
- [x] Data types and constraints
- [x] ALTER TABLE basics
- [x] Aggregate, string, date and numeric functions
- [x] GROUP BY, HAVING and ROLLUP
- [x] Joins and self joins
- [x] UNION and UNION ALL
- [x] Subqueries
- [x] Views
- [x] Stored procedures
- [x] Triggers
- [x] Transactions, SAVEPOINT and ACID (needs more revision)

### Current next topic
- [ ] PRIMARY KEY and FOREIGN KEY — practise with the Department and Student_Department example in Section 5.

### Further topics to learn / revise
- [ ] Normalization: 1NF, 2NF and 3NF
- [ ] Window functions: ROW_NUMBER, RANK and DENSE_RANK
- [ ] CTEs (`WITH`)
- [ ] CASE expressions
- [ ] Temporary tables
- [ ] EXPLAIN and query optimization
- [ ] More interview-style SQL problems

---

**Practice tip:** Keep this file as your master revision note. Run one section at a time in MySQL Workbench. Some examples use separate tables (`Employee`, `Teacher`, `Person`, `Account`) and are templates; create those tables before running those examples.
