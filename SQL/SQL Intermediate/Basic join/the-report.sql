-- the-report
-- https://www.hackerrank.com/challenges/the-report/problem?isFullScreen=true

/*
Ketty gives Eve a task to generate a report containing three columns: 
Name, Grade and Mark. Ketty doesn't want the NAMES of those students who 
received a grade lower than 8. The report must be in descending order by 
grade -- i.e. higher grades are entered first. If there is more than one student 
with the same grade (8-10) assigned to them, order those particular students by
 their name alphabetically. Finally, if the grade is lower than 8, use "NULL" as 
 their name and list them by their grades in descending order. If there is more than
  one student with the same grade (1-7) assigned to them, order those particular students 
  by their marks in ascending order.
Write a query to help Eve.
*/


/* Write your PL/SQL query statement below */

SET NULL "NULL";
SET FEEDBACK OFF;
SET ECHO OFF;
SET HEADING OFF;
SET WRAP OFF;
SET LINESIZE 10000;
SET TAB OFF;
SET PAGES 0;
SET DEFINE OFF;

/*
Enter your query here.
Please append a semicolon ";" at the end of the query and enter your query in a 
single line to avoid error.
*/


SELECT 
CASE
    WHEN GRADE<8 THEN NULL
    ELSE NAME
END as NAME,
GRADE,
MARKS
FROM STUDENTS, GRADES
WHERE MARKS BETWEEN MIN_MARK AND MAX_MARK
ORDER BY GRADE DESC, NAME ASC, MARKS ASC; 
--where marks between min_mark and max_mark
--WHERE (TRUNC(MARKS/10))*10 = MIN_MARK

exit;


/*
based on condition grade we need to give either null or name - so use case when-then-else end block
we need to join both tables but needs to be done by comparing whre the marks of students lie between 
min and max grade
then for ordering we have no problem for null case as names are unique and orderd asc , and all null ordered by max marks
*/


