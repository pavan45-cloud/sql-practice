USE Collegedb;
-- UNION :Combines the result of two or more into 1 resultand remove duplicates
-- rules :Both SELECT queries should return the same number of columns.
-- ex1:print all names 
SELECT Name FROM student
UNION
SELECT Name FROM Student;

-- ex2:
SELECT Name,Age,Branch FROM Student
UNION
SELECT Name,Age,Branch FROM Student 

-- ex:Q1: Display the names of students who are either in the CSE branch OR have an age greater than 26. Remove duplicate names.
SELECT Name FROM Student
WHERE Branch='CSE'

UNION

SELECT Name FROM Student
WHERE Age>26;

-- 🟢 Q1 — Basic UNION -->Display the names of students who are from CSE OR have an age greater than 25. Remove duplicates.
 
SELECT Name FROM Student 
WHERE Branch='CSE'
UNION
SELECT Name FROM Student 
WHERE Age>25;


-- Q2 — UNION with two columns --?Display Name and Age of students who are from ECE OR have an age less than 22. Remove duplicate rows. 
SELECT Name,Age FROM Student 
WHERE BrancH='ECE'
UNION
SELECT Name,Age FROM Student 
WHERE Age<22;

-- Q3 — Display the names of students who are from Mech OR have an age greater than 30, combine the results using UNION, and sort the final result alphabetically. 
SELECT Name FROM Student
WHERE Branch='Mech'
UNION
SELECT Name FROM  student
WHERE Age>30
ORDER BY Name;

-- Q4 -->Display the Name and Branch of students who are: from CSE OR from ECE 
SELECT Name,Branch FROM Student
WHERE Branch ='CSE'
UNION
SELECT Name,Branch FROM Student
WHERE Branch='ECE';

-- Q5 — Display the names of students who are: from CSE OR age greater than 25 OR age less than 21 
SELECT Name FROM Student
WHERE Branch='CSE'

UNION
SELECT Name FROM Student
WHERE Age>25

UNION
SELECT Name FROM Student
WHERE Age <21;

-- UNION ALL = combine two results + keep duplicates
-- Q1 Display the names of students who are from CSE OR have an age greater than 20.

SELECT Name From Student
WHERE Branch='CSE'

UNION ALL

SELECT Name FROM Student
WHERE Age>20;

 -- Q2 Display the Name and Age of students who are: from ECE OR have an age less than 22 
SELECT Name,Age FROM Student
WHERE Branch='ECE'
UNION ALL

SELECT Name,Age FROM Student
WHERE Age<22;


-- Q1 Display Name, Age, and a new column called Category. Age >= 21 → 'Adult' Age < 21 → 'Young' 
 -- to add new column to the table
ALTER TABLE Student
ADD Category VARCHAR(50);


SET SQL_SAFE_UPDATES=0;
UPDATE Student
SET Category=
CASE
    WHEN Age>=21 THEN 'Adult'
	ELSE 'Young'
END;
SET SQL_SAFE_UPDATES=1;

SELECT Name,Age,Category FROM Student;
-- Q2 Display Name, Age, and a new column called Age_Group:
-- Age >= 30 → 'Senior' 
-- Age >= 21 → 'Adult' 
-- Age < 21 → 'Young'

ALTER TABLE student
ADD Age_Group VARCHAR(50);

SET SQL_SAFE_UPDATES=0;
UPDATE Student
SET Age_Group=
CASE
   WHEN Age>=30 THEN 'Senior'
   WHEN Age>=21 THEN 'Adult'
   ELSE 'Young'
END;
SET SQL_SAFE_UPDATES=1;
SELECT* FROM Student;

-- Q3 Display Name, Branch, and a new column called Branch_Type:
-- CSE → 'Computer'
-- ECE → 'Electronics'
-- Everything else → 'Other' 

ALTER TABLE Student
ADD Branch_Type VARCHAR(50);

SET SQL_SAFE_UPDATES=0;
UPDATE student
SET Branch_Type=
CASE
	 WHEN Branch='CSE' THEN 'Computer'
	 WHEN Branch='ECE' THEN 'Electronics'
	 ELSE 'Other'
END;
SET SQL_SAFE_UPDATES=1;
	 
SELECT*FROM Student;






-- COALESCE: COALESCE returns the first value that is NOT NULLL
-- THINK LIKE GIVE ME FIRST AVAILABLE VALUE
  
  
 -- Q1: Display Name and Age. If Age is NULL, display 0 instead. 
SELECT Name,COALESCE(Age,0) AS Age FROM Student;

-- Q2  Display Name and Email. If Email is NULL, display 'No Email'
SELECT Name,COALESCE(Email,'No email') AS Email FROM Student;

--  Q3 Display Name and Age_Status. If Age is available → display the actual ageIf Age is NULL → display 'Age Not Available'
SELECT Name,COALESCE(Age,'Age Not Available') AS Age_status
FROM Student;



-- String Functions
-- 1. UPPER()->converts text to uppercase. 
SELECT Name,UPPER(Name) AS UPPER_Name
 FROM Student;
 
-- LOWER()->converts text to lowercase.
SELECT Name,LOWER(Name) AS LOWER_Name FROM Student;


-- LENGTH()--> It is a String Function used to find the number of Characters/bytes in a String
-- EX1:To find the length of the string 
SELECT LENGTH('Pavan');
-- EX2: 
SELECT Name,LENGTH(Name) AS Name_Length
FROM Student; 


-- CONCAT() Means It combines multiple text values into 1 string
 -- ex 1:
 SELECT CONCAT('Hello ','Pavan');

-- ex2 : Student name + branch
SELECT CONCAT(Name,'-',Branch) As Student_info
FROM Student;


-- TRIM()-> Removes spaces at the beginning and ending 
-- EX1:
SELECT TRIM('     Pavan      ');

-- ex2:
SELECT TRIM(Name) AS Clean_Name FROM Student; 


-- SUBSTRING() -->means: Take only a part of a text.
-- EX1:
SELECT SUBSTRING('PAVAN',1,4);
 --  INDEX position stats with 1 not zero
 -- ('PAVAN',1,4)-->start at 1 , 4 means take  4 characters-->

SELECT SUBSTRING('PAVAN',2,5);

-- EX2:
SELECT Name,SUBSTRING(Name,2,4) AS Short_Name
FROM Student;

-- Date Functions.

-- CURDATE--> IT  Display today's Date
-- EX1:
SELECT CURDATE();
-- EX2 isplay every student's name and today's date.
SELECT Name,CURDATE() AS Today 
FROM Student;
 
-- NOW()->IT displays the current date and time.
SELECT Name,NOW() AS Current_date_time 
FROM Student;


-- YEAR()--> Extract the year from 2026-08-13.
SELECT YEAR('2026-08-13');


-- TO add new colum to the student table
ALTER TABLE Student
ADD Join_Date DATE;
SELECT* FROM Student;
 
SET SQL_SAFE_UPDATES=0;
UPDATE Student
SET Join_Date='2025-07-15' ;
SET SQL_SAFE_UPDATES=1;

-- Extract the year from 2025-07-15. 
SELECT Name,Join_Date,YEAR(Join_Date) AS Join_Year
FROM Student;

--  Extract the Month from 2025-07-15.  
	SELECT Name,Join_Date ,MONTH(Join_Date) As Join_Month
    FROM  Student;
-- Extract the day from 2025-07-15. 
SELECT Name,Join_Date,Day(Join_Date) AS Join_Date
FROM Student;


-- Date Format:Display 2026-08-13 as 13-08-2026.
SELECT DATE_FORMAT('2026-08-13','%d-%m-%y');

-- ex2: DISPLAY 15-07-2025 instead of 2025-07-15. 
SELECT Name ,DATE_FORMAT(Join_Date,'%d-%m-%y') AS Formatted_Date
FROM Student;
 
 
--  DATEDIFF()--> it shows the diff between 2 dates
SELECT DATEDIFF('2026-08-13','2026-01-01');

-- EX2:  Find how many days have passed since each student's joining date.
 SELECT Name,Join_Date,DATEDIFF(CURDATE(),Join_Date) AS Days_completed
 FROM Student;
 