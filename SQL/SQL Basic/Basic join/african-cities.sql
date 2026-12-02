
-- african cities
-- https://www.hackerrank.com/challenges/african-cities/problem?isFullScreen=true

/* Write your PL/SQL query statement below */


SET FEEDBACK OFF;
SET ECHO OFF;
SET HEADING OFF;
SET WRAP OFF;
SET LINESIZE 10000;
SET TAB OFF;
SELECT CITY.name
FROM CITY, COUNTRY
WHERE CITY.CountryCode = COUNTRY.Code 
AND COUNTRY.Continent='Africa';
exit;

/*

*/