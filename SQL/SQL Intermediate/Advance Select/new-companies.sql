# new-companies
# https://www.hackerrank.com/challenges/py-hello-world/problem?isFullScreen=true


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

SELECT C.COMPANY_CODE, C.FOUNDER, 
    COUNT(DISTINCT(L.LEAD_MANAGER_CODE)),
    COUNT(DISTINCT(S.SENIOR_MANAGER_CODE)),
    COUNT(DISTINCT(M.MANAGER_CODE)),
    COUNT(DISTINCT(E.EMPLOYEE_CODE))
FROM COMPANY C,
    LEAD_MANAGER L,
    SENIOR_MANAGER S,
    MANAGER M,
    EMPLOYEE E
WHERE C.COMPANY_CODE = L.COMPANY_CODE
    AND C.COMPANY_CODE = S.COMPANY_CODE
    AND C.COMPANY_CODE = M.COMPANY_CODE
    AND C.COMPANY_CODE = E.COMPANY_CODE
GROUP BY C.COMPANY_CODE, C.FOUNDER
ORDER BY SUBSTR(C.COMPANY_CODE,1);

exit;


/*
we nee count of the distinct people in diff tables
so we need count(distict()) and we need to join the tables(inner join)
but count is actually a group function so to use in select clause we need to group by company code
and we need name as well
so we group that as well

*/