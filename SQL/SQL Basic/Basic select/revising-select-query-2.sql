
-- revising-the-select-query-2
-- https://www.hackerrank.com/challenges/revising-the-select-query-2/problem?isFullScreen=true

/* Write your PL/SQL query statement below */

SET FEEDBACK OFF;
SET ECHO OFF;
SET HEADING OFF;
SET WRAP OFF;
SET LINESIZE 10000;
SET TAB OFF;

SELECT NAME
FROM CITY
WHERE COUNTRYCODE='USA'
AND POPULATION>120000;


exit;


/*

*/