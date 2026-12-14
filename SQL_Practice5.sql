USE Collegedb;


-- alter--> changes the structure of the table,while
-- Update changes the data inside the table
  
-- ALTER TABLE:it is used when u want to change the structure of an existing table
-- it can be used to: ADD a column,Modify a column,Rename a column.Drop a colum,Rename a table

-- 1.Add a column 
ALTER TABLE student
ADD Phone VARCHAR(50);
SELECT *FROM Student;


-- 2.Add column with a default value
ALTER TABLE Student 
ADD Status VARCHAR(20) DEFAULT 'Active';

-- 3. MODIFY a Column
 -- MODIFY Changes the definition of an existing column
-- suppose Name VARCHAR(50) IS there,and we need to allow 100 characters

ALTER TABLE Student
MODIFY Name VARCHAR(100);

-- 3.Change a Column :to change a column
ALTER TABLE student
CHANGE Name Student_Name VARCHAR(100); 


-- 4. Drop a column: This permanently removes the column and its data.
ALTER TABLE Student
DROP COLUMN Category;
SELECT* FROM Student;

-- 5.rename a table

ALTER TABLE student
RENAME TO Students;


-- VIEW:Save a query ans use its result like a virtual table
-- We use Views mainly for reusability, simplifying complex queries, security, and consistent access to data.

-- Q1: Create a View called Student_Basic that displays:Name | Age | Branch
CREATE VIEW  Student_basics AS
SELECT Student_Name,Age,Branch FROM Students;
SELECT* FROM Student_basics;

-- Q2:  Create a View called Adult_Students that displays students whose age is 21 or greater.
-- The View should contain:Name | Age | Branch
Create VIEW Adult_Students AS
SELECT Student_Name,Age,Branch From Students
WHERE Age>=21;

SELECT * FROM Adult_Students;


-- Q3: Create a View called Student_Department that displays:
-- Student Name | Age | Department Name 
-- Use Student and Department with the appropriate JOIN. 

CREATE VIEW Student_Department AS
SELECT Students.Student_Name,Students.Age,Department.Dept_name  FROM Students
JOIN Department
ON Students.Dept_id=Department.Dept_id;

SELECT * FROM Student_Department;

-- Q4 — Query the View
-- Using your Adult_Students View from Q2:Display only the students whose branch is CSE. 
SELECT Student_Name From Adult_Students
WHERE Branch='CSE';

-- Q5 — Delete a View
DROP VIEW Student_Basics;






-- Index: An index is a shortcut that helps the database find data faster.
-- An index is a database object that improves the speed of the data retireval from a table,especially for colums frequently used in searches,joins and sorting
-- But also Indexes require additional storage and can make INSER,UPDATE,AND DELETE Operations Slower because the index also needs to be maintained

-- Q1:Create an index named idx_student_name on the Student_Name column of the Students table.
Create INDEX idx_Student_name
ON Students(Student_Name);
SELECT * FROM Students;



-- Q2 create an index named idx_branch on the Branch column.
CREATE INDEX idx_branch
ON Students(Branch);

SHOW INDEX FROM Students
WHERE Key_name=idx_student_name;

DROP INDEX idx_branch ON Students;
DROP INDEX idx_Student_name ON Students;

 -- SQL Transaction: A transaction is a sequence of one or more sql operations treated as a single unit of work
-- We use COMMIT to permanently save the changes,ROLLBACK to undo Uncommitted changes,
-- SAVEPOINT to create a checkpoint within a transaction.
-- Imagine an ATM
-- You have:
-- Pavan's account = ₹1000
-- Ravi's account  = ₹500
-- You want to send ₹200 from Pavan to Ravi.
-- Two things must happen:
-- 1️⃣ Pavan loses ₹200
--    ₹1000 → ₹800

-- 2️⃣ Ravi receives ₹200
--    ₹500 → ₹700
-- 🚨 Problem

-- What if this happens?
-- Pavan → ₹800 ✅
-- Ravi  → ₹500 ❌

-- The ₹200 disappeared!
-- We don't want that.
-- That's why we use a TRANSACTION.

-- Q1 — COMMIT:Pavan's Student_id = 101. Change Pavan's age to 23 and permanently save the change using a transaction.
START TRANSACTION;
UPDATE Students
SET Age =30
WHERE Student_id='100';

COMMIT;

SELECT*FROM Students
WHERE Student_id=100;



--  Q2:Pavan's current age is 23.Start a transaction and change Pavan's age to 99.Then realize it was a mistake and undo the change using ROLLBACK.
START TRANSACTION;
UPDATE Students
SET Age=23
WHERE Student_id=101;

SELECT * FROM Students
WHERE Student_id=101;
ROLLBACK;

SELECT*FROM Students
WHERE Student_id=101;
COMMIT;



-- SAVEPOINT: CHECKPOINT
-- Imagine you're playing a game

-- You start playing:
-- START
--   ↓
-- Level 1
--   ↓
-- Level 2
-- You reach Level 2 and save your game:
-- ⭐ SAVEPOINT A
-- Then:
-- Level 3
--   ↓
-- Level 4
--   ↓
-- You die 💀
-- You don't want to restart from the beginning.
-- You want to go back to:
-- ⭐ SAVEPOINT A
-- So:
-- ROLLBACK TO A
-- You go back to the checkpoint.


START TRANSACTION;

UPDATE Students
SET Age = 24
WHERE Student_id = 102;

SAVEPOINT A;

UPDATE Students
SET Age = 30
WHERE Student_id = 103;

SELECT Student_id, Student_Name, Age
FROM Students
WHERE Student_id IN (102,103);

ROLLBACK TO A;

SELECT Student_id, Student_Name, Age
FROM Students
WHERE Student_id IN (102,103);

COMMIT;


-- Stored procedures
-- A stored procedures is a set of sql statements stored  in
-- the databased that can be executed whenever needed 
-- Why are Stored Procedures useful?
-- 1. Reusability
-- Write the SQL once:
-- Create procedure
--        ↓
-- CALL whenever needed
-- 2. Reduces repeated SQL
-- Instead of repeatedly writing complex queries, call the procedure.

-- 3. Can contain multiple statements
-- A procedure can perform several operations in sequence.

-- 4. Can accept parameters
-- This is where procedures become really useful.


-- EX1: PRINT STUDENTS TABLE
DELIMITER //
CREATE PROCEDURE Showstudents()
BEGIN
     SELECT*FROM Students;
END //
DELIMITER ;
 CALL Showstudents();
 
 -- Q1:Create a procedure called:ShowCSEStudents
-- It should display:Student_Name | Age | Branch
-- but only students from CSE.

DELIMITER //
CREATE Procedure Showcseestudents()
BEGIN
    SELECT Student_Name,Age,Branch FROM Students
    WHERE Branch='CSE';
END //
DELIMITER ;

CALL Showcseestudents();


-- Q1 — Procedure with a parameter
-- Create a procedure called:GetStudentsByAge
-- It should take an age as input and display:
-- Student_Name | Age | Branch
-- for students whose age is greater than or equal to the given age.


DROP PROCEDURE IF EXISTS Getstudentbyage;
DELIMITER //
CREATE PROCEDURE Getstudentbyage(IN age_value INT)
BEGIN
    SELECT Student_Name,Age,Branch FROM Students
    WHERE Age>=age_value;
END//
DELIMITER ;
CALL Getstudentbyage(25);



-- Q2 — Procedure with a parameter
-- Create a procedure called:GetStudentById
-- It should take a Student_id as input and display:
-- Student_Name | Age | Branch | Email
DROP PROCEDURE IF EXISTS Getstudentbyid;
DELIMITER //
CREATE PROCEDURE Getstudentbyid(IN stu_id INT )
BEGIN
     SELECT Student_Name,Age,Branch,Email FROM Students
     WHERE Student_id=stu_id;
END //
DELIMITER ;
CALL Getstudentbyid(100);

