
-- average-function
-- https://www.hackerrank.com/challenges/revising-aggregations-the-average-function/problem?isFullScreen=true

/* Write your PL/SQL query statement below */

SET FEEDBACK OFF;
SET ECHO OFF;
SET HEADING OFF;
SET WRAP OFF;
SET LINESIZE 10000;
SET TAB OFF;
select avg(POPULATION)
from CITY
where DISTRICT like 'California';
exit;


/*

*/