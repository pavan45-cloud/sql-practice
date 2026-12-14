
USE Collegedb;
-- joins:A JOIN combines rows from two or more tables using a related column.

CREATE TABLE Department(
        Dept_id VARCHAR(10) PRIMARY KEY,
        Dept_name VARCHAR(50)
);

INSERT INTO Department(Dept_id,Dept_name)
VALUES
('D1','ECE'),
('D2','CSE'),
('D3','civil'),
('D4','Mech'),
('D5','CA'),
('D6','Degree');
SHOW TABLES;
SELECT* FROM Department;
SELECT * FROM Students;

--  join and inner join bit are same
-- INNER JOIN: Give me only matching records from both tables.
-- Formula for join
-- SELECT columns
-- FROM Table1
-- INNER JOIN Table2
-- ON Table1.common_column = Table2.common_column;


-- Q1 — Basic INNER JOIN Display:Student Name | Department Name 
SELECT Students.student_Name,Department.dept_name
-- means select name from student and dept-name from department
FROM Students
INNER JOIN Department
-- Connect Student with Department.
ON Students.Dept_id=Department.Dept_id;


-- Q2- Display the names and department names of students whose age is greater than 20.
SELECT Student.name,Department.Dept_name
FROM Student
INNER JOIN Department
ON Student.Dept_id=Department.Dept_id
WHERE Student.Age>20;

-- Q3:Display: Student_id | Name | Department Name
SELECT Student.student_id,Student.name,Department.Dept_name
FROM student INNER JOIN Department
ON Student.Dept_id=Department.Dept_id;

 -- Q4:Display student names and department names, ordered by student name alphabetically.   
 SELECT Student.name,Department.Dept_name
 FROM student
 INNER JOIN Department
 ON Student.Dept_id=Department.Dept_id
 ORDER BY name;
 
 
 -- Q5 Display students whose age is greater than 20, along with their department name, ordered by age from highest to lowest.
 SELECT Student.name,Department.Dept_name
 FROM Student
 INNER JOIN Department
 ON Student.Dept_id=Department.Dept_id
 WHERE Student.Age>20 ORDER BY Student.Age DESC;
 
 
 
 
 
 
 
 
 -- LEFT JOIN:Give me ALL students, and give me the department if a match exists
 -- Don't lose anything from my LEFT table
 -- simply :ALL left rows + matching right rows
 
-- Q1 Display all students, along with their department name.
 SELECT Student.name, Department.Dept_name
 FROM Student
 LEFT JOIN Department
 ON Student.Dept_id=Department.Dept_id; 
 
-- Q2 Display students who do not have a matching department.
SELECT Students.student_Name,Students.Student_id
FROM Students
LEFT JOIN Department
ON Students.Dept_id=Department.Dept_id
WHERE Department.Dept_id is NULL;


-- Q3 Display:Student Name | Age | Department Name

SELECT Student.name,Student.Age,Department.Dept_name
FROM Student
LEFT JOIN Department
ON Student.Dept_id=Department.Dept_id
ORDER BY Student.Age DESC;







-- RIGHT JOIN  = ALL rows from RIGHT + matching rows from LEFT
-- Q1:Display:Department Name | Student Name
SELECT Students.student_name, Department.Dept_name
FROM Students
RIGHT JOIN Department
ON Students.Dept_id=Department.Dept_id;

-- Q2:Select specific columns-->Display:Dept_id | Department Name | Student Name
SELECT Department.Dept_id,Department.Dept_name, Student.name
From Student
RIGHT JOIN Department
ON Student.Dept_id=Department.Dept_id; 
 
 -- Q3: Find departments without students Display only:Department Name
SELECT Department.Dept_name From StudentS
RIGHT JOIN Department
ON StudentS.Dept_id=Department.Dept_id
WHERE StudentS.Dept_id IS NULL;

-- Q4 Display all departments and student names, but only for students whose age is greater than 20.
SELECT Department.Dept_name ,Students.name,Students.Age From Student
RIGHT JOIN Department
ON Student.Dept_id=Department.Dept_Id
WHERE Student.Age>20;
SELECT * FROM Student;
Select * From Department;

-- Q5:Display: Department Name | Student Name Sort the result by Department Name alphabetically.
SELECT  Department.Dept_name,Students.student_name FROM Students
RIGHT JOIN Department
ON Students.Dept_id=Department.Dept_id
ORDER BY Department.Dept_name ASC;

-- Q6  Find the number of students in each department.
SELECT Department.Dept_name,COUNT(Students.Student_id) AS Total_Students From Students
RIGHT JOIN Department
ON Students.Dept_id=Department.Dept_id
GROUP BY Department.Dept_name;


-- Q7 — Display departments that have at least 2 students.
-- Expected:Department Name | Total_Students
SELECT Department.Dept_name, COUNT(Student.Student_id) AS Total_Students
FROM Student
RIGHT JOIN Department
ON Student.Dept_id=Department.Dept_id
GROUP BY Department.Dept_id,Department.Dept_name
HAVING COUNT(Student.Student_id)>=2;

-- Q8 — Find the department(s) that have no students assigned.
-- Return:Dept_id | Dept_name
SELECT Department.Dept_id ,Department.Dept_name
FROM Student
RIGHT JOIN Department
ON Student.Dept_id=Department.Dept_id
WHERE Student.Student_id IS NULL;


-- FULL OUTER JOIN:FULL OUTER JOIN RETURNS ALL ROWS FROM BOTH SIDES
-- MATCHING ROWS ARE COMBINED,IF THER IS NOT MATCH,-- NULL APPEARS FOR THE MISSING TABLE
-- MySQL does NOT directly support FULL OUTER JOIN. so we will use Full outer joint=Left joi + right join 
SELECT Student.name,Department.Dept_name FROM Student
LEFT JOIN Department
ON Student.Dept_id=Department.Dept_id

UNION

SELECT Student.name,Department.Dept_name From Student
RIGHT JOIN Department
ON Student.Dept_id=Department.Dept_id;




-- =========================
-- SELF JOIN :A SELF JOIN is used when one row shows a relationship to another row in the same table.
-- =========================
CREATE TABLE Person(
	Person_id INT PRIMARY KEY,
	Name VARCHAR(50),
	Friend_id INT
);
INSERT INTO Person(Person_id,Name,Friend_id)
Values
(1,'pavan',2),
(2, 'Ravi', 3),
(3, 'Kiran', NULL),
(4, 'Arun', 1);
SELECT * FROM Person;

-- Q1 — Display person and their friend 
SELECT P.name AS Person,F.name AS Friend
FROM Person P JOIN Person F
ON P.friend_ID=F.Person_id;

-- Q2 — Display Person ID, Person and Friend
 SELECT P.Person_id,P.Name AS Person,F.Name as Friend
 FROM Person P JOIN Person F
 ON P.Friend_id=F.person_id;

-- Q3 — Display ALL people, including people without friends
SELECT P.Name AS Person,F.Name AS Friend
FROM Person P LEFT JOIN Person F
ON P.Friend_id=F.Person_id;

-- Q4 — Display people who don't have a friend
SELECT P.Name AS Person
FROM PERSON P LEFT JOIN PERSON F
ON P.Friend_id=F.person_id
WHERE P.Friend_id IS NULL;


-- Q5 — Display complete relationship
SELECT
    P.Person_ID,
    P.Name AS Person,
    P.Friend_ID,
    F.Name AS Friend
FROM Person P
LEFT JOIN Person F
ON P.Friend_ID = F.Person_ID;

-- Q6 — Display people whose friend's name starts with R
SELECT P.Name as Person,F.Name as Friend
FROM PERSON P JOIN PERSON F
ON P.Friend_id=F.Person_id
WHERE F.Name LIKE 'R%';




-- CROSS JOIN returns every possible combination of rows from two tables.
-- Q1 Create every possible combination of students and departments. 
SELECT Students.student_name,Department.Dept_name FROM Students
CROSS JOIN Department;

-- Q2:Display:Student Name | Department Name but show only combinations where the student's Branch is CSE.
SELECT Students.student_name ,Department.Dept_name FROM Students
CROSS JOIN Department
WHERE Students.Branch='CSE';


-- Q3:Display every possible combination of:Student name,Department name

-- BUT only include combinations where:

-- The student's age is greater than 20
-- The student's branch is CSE or ECE
-- Sort the final result by Student name alphabetically

SELECT Students.student_name,Department.Dept_name From Students
CROSS JOIN Department
WHERE Students.Age>20 AND Students.Branch IN('CSE','ECE')
ORDER BY Students.Student_name ASC;