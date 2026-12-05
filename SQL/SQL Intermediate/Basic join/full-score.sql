-- full-score
-- https://www.hackerrank.com/challenges/full-score/problem?isFullScreen=true

/*
Write a query to print the respective hacker_id and name of hackers who achieved full scores 
for more than one challenge. Order your output in descending order by the total number of
 challenges in which the hacker earned a full score. If more than one hacker 
received full scores in same number of challenges, then sort them by ascending hacker_id.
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
Please append a semicolon ";" at the end of the query and enter your query in a single line to avoid error.
*//


SELECT  S.hacker_id, H.name
FROM HACKERS H, SUBMISSIONS S, CHALLENGES C, DIFFICULTY D
WHERE S.CHALLENGE_ID = C.CHALLENGE_ID 
AND C.DIFFICULTY_LEVEL = D.DIFFICULTY_LEVEL 
AND S.hacker_id = H.hacker_id
AND S.SCORE = D.SCORE
GROUP BY S.hacker_id, H.name
HAVING Count(c.CHALLENGE_ID) > 1
order By count(c.CHALLENGE_ID) desc, hacker_id asc;

exit;


/*
first we need to compare each hackerid's score with the total score - filter rows - where
from submission table to difficuly table
so we need to connect multiple tabels here using join
note - hackerid in challenges is the creator while the hackerid in submissions is the person who solved
then to find ppl with more than 1 challenge having full score
on top of the where condition 
we find count for each hackerid in submissions how many cids are done - group by hackerid and count of challenge id
*/