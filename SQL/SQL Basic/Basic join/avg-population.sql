
-- average-population-of-each-continent
-- https://www.hackerrank.com/challenges/average-population-of-each-continent/problem?isFullScreen=true

/* Write your PL/SQL query statement below */

SET FEEDBACK OFF;
SET ECHO OFF;
SET HEADING OFF;
SET WRAP OFF;
SET LINESIZE 10000;
SET TAB OFF;
SELECT Country.Continent, FLOOR(AVG(City.Population))
FROM COUNTRY, CITY
WHERE CITY.CountryCode = COUNTRY.Code
GROUP BY Country.Continent;
exit;


/*

*/