
-- asian-population
-- https://www.hackerrank.com/challenges/asian-population/problem?isFullScreen=true

/* Write your PL/SQL query statement below */


SET FEEDBACK OFF;
SET ECHO OFF;
SET HEADING OFF;
SET WRAP OFF;
SET LINESIZE 10000;
SET TAB OFF;
SELECT SUM(City.Population)
FROM CITY, COUNTRY
WHERE COUNTRY.Code = CITY.CountryCode 
AND COUNTRY.Continent LIKE 'Asia';

exit;

/*

*/