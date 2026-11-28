USE SQL_Practice;

CREATE TABLE Student_Revision (
    id INT PRIMARY KEY,
    name VARCHAR(50),
    department VARCHAR(50),
    marks INT,
    age INT,
    city VARCHAR(50)
);

INSERT INTO Student_Revision VALUES
(1, 'Kiran', 'CSE', 85, 22, 'Bangalore'),
(2, 'Priya', 'ECE', 75, 21, 'Mysore'),
(3, 'Rahul', 'CSE', 92, 23, 'Bangalore'),
(4, 'Anu', 'ISE', 65, 22, 'Mangalore'),
(5, 'Ravi', 'ECE', 80, 24, 'Bangalore'),
(6, 'Sneha', 'CSE', 95, 21, 'Mysore'),
(7, 'Arun', 'ISE', 55, 23, 'Bangalore');

SELECT * FROM Student_Revision 
WHERE marks>75;

SELECT * FROM Student_Revision
WHERE marks>75 AND city='Bangalore'; 

SELECT * FROM Student_Revision
WHERE marks>75 OR city='Bangalore'; 

SELECT * FROM Student_Revision
WHERE marks BETWEEN 80 AND 90;

SELECT * FROM Student_Revision
WHERE marks IN (80 );

SELECT * FROM Student_Revision
WHERE city IN ('Bangalore');

SELECT * FROM Student_Revision
WHERE city IN ('Bangalore') AND marks>75;

SELECT * FROM Student_Revision
WHERE city NOT IN ('Bangalore');

SELECT * FROM Student_Revision
WHERE city NOT IN ('Bangalore')
LIMIT 2;

SELECT * FROM Student_Revision 
ORDER BY city DESC;

SELECT * FROM Student_Revision 
ORDER BY city ASC;

SELECT * FROM Student_Revision 
WHERE age=22;

SELECT * FROM Student_Revision 
WHERE age!=22;

SELECT * FROM Student_Revision 
WHERE name LIKE 'A%';                 -- This Query Helps to Return Those Data Whose name is Starts With Letter A 

SELECT * FROM Student_Revision 
WHERE name LIKE '%A';                 -- This Query Helps to Return Those Data Whose name is Ends With Letter A 

SELECT * FROM Student_Revision 
WHERE name LIKE '%A%';                -- This Query Helps to Return Those Data Whose name is Contains a Letter A 

--  Aggregate Functions

SELECT COUNT(*) FROM Student_Revision;

SELECT COUNT(name) FROM Student_Revision 
WHERE marks>75;

SELECT min(marks) as Min_Marks FROM Student_Revision;
SELECT max(marks) as Max_Marks FROM Student_Revision;
SELECT avg(marks) as Avg_Marks FROM Student_Revision;
SELECT sum(marks) as Sum_Marks FROM Student_Revision;

SELECT name,UPPER(NAME) AS Upper_Case FROM Student_Revision;
SELECT name,LOWER(name) AS Lower_Case FROM Student_Revision;

SELECT CONCAT(name,'<',city,'>') as User_Concat FROM Student_Revision;

SELECT CURDATE();  -- Today's Date 
SELECT TIMESTAMP('2026-11-27', '10:30:00'); 

--  If Conditions
 SELECT name,gender,
   IF(gender='Female','yes','no') as Is_Female 
   FROM Student_Revision;
   
   