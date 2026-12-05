# weather-observation-station5
# https://www.hackerrank.com/challenges/weather-observation-station-5/problem?isFullScreen=true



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

/*
fint he name and length of shprtest and slongest city name
orderd alphabetically
*/
SELECT *
FROM (
SELECT CITY, length(CITY)
FROM STATION
WHERE length(CITY)=(select min(length(CITY)) from STATION)
ORDER BY CITY
)
WHERE ROWNUM <=1;

SELECT *
FROM(
SELECT CITY, length(CITY)
FROM STATION 
ORDER BY length(CITY) DESC, CITY ASC
)
WHERE ROWNUM<=1;
exit;

/*

approach:
we need city name and length of city names
first we get that and from that we need to pick rows that are of smallest length(using subquery)
OR instead of subquery we jsut order by length asd/desc
then in the end we pick the row number 1
by wrapping in another select clause because rownum will change when we order
*/
