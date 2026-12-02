
-- revising-the-select-query
-- https://www.hackerrank.com/challenges/revising-the-select-query/problem?isFullScreen=true

/* Write your PL/SQL query statement below */

SET FEEDBACK OFF;
SET ECHO OFF;
SET HEADING OFF;
SET WRAP OFF;
SET LINESIZE 10000;
SET TAB OFF;

SELECT *
FROM CITY
WHERE COUNTRYCODE LIKE 'USA'
AND POPULATION>100000;


exit;


/*

*/