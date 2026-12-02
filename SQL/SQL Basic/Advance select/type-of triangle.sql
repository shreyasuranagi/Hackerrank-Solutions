
-- type-of-triangle
-- https://www.hackerrank.com/challenges/what-type-of-triangle/problem?isFullScreen=true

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
Please append a semicolon ";" at the end of the query and enter your query in a single line to avoid error.
*/
SELECT 
    CASE 
        WHEN A+B<=C THEN 'Not A Triangle'
        WHEN (A=B AND B=C AND C=A) THEN 'Equilateral'
        WHEN (A=B OR B=C OR C=A) THEN 'Isosceles'
        ELSE 'Scalene'
    END AS out
FROM TRIANGLES;
exit;


/*

*/