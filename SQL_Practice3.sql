USE Collegedb;
-- Subquery: A query inside another query
-- Q1 —  Find students whose age is greater than Pavan's age.
SELECT Name ,Age FROM Student
WHERE Age>(
    SELECT Age FROM Student
    WHERE Name='Pavan');
    
-- Q2 Find students whose age is greater than the average age of all students.
 SELECT Name,Age FROM Student
 WHERE Age>(
     SELECT AVG(Age) FROM Student);
     
-- Q3: Find students whose age is less than Sunil's age.
 SELECT Name,Age FROM Student
 WHERE Age<(
      SELECT Age FROM Student
      WHERE Name='sunil');
      

-- Q4 Find the student's who have the maximum age.
SELECT Name,Age FROM Student
WHERE Age=(
   SELECT MAX(Age) From Student); 
   
--  -- Q4 Find the student's who have the maximum age.

SELECT Name,Age From Student
WHERE Age=(
   SELECT MIN(Age) From Student);
   
   
   -- SUBQUERY +IN
   -- = → inner query should return ONE value
   -- IN → inner query can return MULTIPLE values 
   
-- Q1 Find students who are in the same branches as students older than 30.
SELECT Name,Branch FROM Student
WHERE Branch IN(
     SELECT Branch FROM Student 
     WHERE Age>30);
     
-- Q2 Find students who belong to the same branch as Pavan.

SELECT Name,Branch FROM Student
WHERE Branch IN(
    SELECT Branch FROM Student
    WHERE Name='Pavan');
    
    -- Q3 Find students who belong to branches where at least one student is older than 25.
SELECT Name,Branch,Age From Student
WHERE Branch IN(
     SELECT Branch FROM Student
     WHERE Age>25);
     
-- Q4: Find students who belong to branches where at least one student is older than 30. 

SELECT Name,Branch,Age FROM Student
WHERE Branch IN(
    SELECT Branch FROM Student
    WHERE Age>30);
    
    
    -- EXISTS = "Is there at least one?"Check whether a ROW EXISTS
  --   Q1 — Find all students if there is at least one student whose age is greater than 30.
  SELECT Name FROM Student
  WHERE EXISTS(
      SELECT 1 --  If you find a matching row, just give me 1."
      FROM Student
      WHERE Age>30);
  
-- Q2 Find all students if there is at least one student from the CSE branch.
  SELECT Name,Age FROM Student
  WHERE EXISTS(
     SELECT 1
     FROM Student
     WHERE BRANCH='CSE');
	
-- Q3 Find all students if there is at least one student named Sunil.
SELECT Name FROM Student
WHERE EXISTS(
    SELECT 1
    FROM Student
    WHERE Name='Sunil');
    
    
    
    
  -- Correlated Subquery : A correlated subaquery is a subquery that depends on the outer query
--  Correlated Subquery — SUPER SIMPLE
-- Now imagine this table:

-- Name	Age	Branch
-- Pavan	22	ECE
-- Hemanth	29	CSE
-- Deepika	20	CSE
-- Sunil	31	Mech

-- Question:
-- Find students who have another student in the SAME branch who is older than them.

-- Let's check students one by one.
-- 👤 First: Pavan
-- Pavan:

-- Age = 22
-- Branch = ECE

-- Ask:
-- Is there another ECE student older than 22?
-- Look at ECE:
-- Pavan → 22
-- Nobody older.
-- ❌ Don't include Pavan.

-- 👤 Second: Hemanth
-- Hemanth:
-- Age = 29
-- Branch = CSE
-- Ask:
-- Is there another CSE student older than 29?
-- CSE students:
-- Hemanth → 29
-- Deepika → 20
-- Nobody older.
-- ❌ Don't include Hemanth.

-- 👤 Third: Deepika

-- Deepika:
-- Age = 20
-- Branch = CSE
-- Ask:
-- Is there another CSE student older than 20?

-- Look at CSE:
-- Hemanth → 29 ✅
-- Deepika → 20
-- YES!
-- ✅ Include Deepika.
-- So the answer is:
-- Deepika 

-- Q1:Find students who have another student in the same branch who is older than them.
SELECT S1.Name,S1.Age,S1.Branch
FROM Student S1
WHERE EXISTS(
     SELECT 1
     FROM Student S2
     WHERE S2.Branch=S1.Branch
     AND S2.Age>s1.Age

-- Q2:Find students who have another student in the same branch who is younger than them.
SELECT S1.Name,S1.Age,S1.Branch FROM Student S1
WHERE EXISTS (
   SELECT 1
   FROM Student S2
   WHERE S2.Branch=S1.Branch
   AND S2.Age<S1.Age);
   


-- ANY:The Condition only needs to be true,for atleast one value returned by the sub query
-- Q1 — USING ANY Find students whose age is greater than ANY student in the CSE branch.
SELECT Name,Age FROM Student
WHERE Age> ANY (
    SELECT Age FROM Student
    WHERE Branch='CSE');


-- Q2: Find students whose age is less than ANY student in the ECE branch
SELECT Name,Age FROM Student
WHERE Age <ANY(
    SELECT Age FROM Student 
    WHERE Branch='ECE');

-- Q3 — ANY Find students whose age is greater than ANY student in the Mech branch. 
    SELECT Name,Age,Branch FROM Student 
    WHERE Age > ANY(
        SELECT Age FROM Student
        WHERE Branch='MECH');
        
        
-- ALL: The condition must be true for every value returned by the subquery
-- Q1 —  Find students whose age is greater than ALL students in the CSE branch. 
SELECT Name,Age FROM Student
WHERE Age >ALL(
     SELECT Age FROM Student
     WHERE Branch='CSE');
     
-- Q2:Find students whose age is less than ALL students in the CSE branch.
 
 SELECT Name,Age FROM Student 
 WHERE Age <ALL(
     SELECT Age FROM Student 
     WHERE Branch='CSE');
     
-- Q3:  Find students whose age is greater than ALL students in the ECE branch.
SELECT Name,Age FROM Student
WHERE Age> ALL(
    SELECT Age FROM Student
    WHERE Branch='ECE');

-- Q4  Find students whose age is less than ALL students in the Mech branch.
SELECT Name,Age,Branch FROM Student
WHERE Age < ALL(
  SELECT Age FROM Student
  WHERE Branch IN('Mech','MECH','mech'));
  
  
  
  