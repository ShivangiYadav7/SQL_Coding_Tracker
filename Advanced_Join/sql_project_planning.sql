-- Problem: SQL Project Planning (HackerRank - Advanced Join)
-- Description: Find the start and end dates of consecutive-day projects, ordered by project duration (ascending) and start date.

-- Example Input (Projects table):
-- Task_ID | Start_Date | End_Date
-- 1       | 2015-10-01 | 2015-10-02
-- 2       | 2015-10-02 | 2015-10-03
-- 3       | 2015-10-03 | 2015-10-04
-- 4       | 2015-10-13 | 2015-10-14
-- 5       | 2015-10-14 | 2015-10-15
-- 6       | 2015-10-28 | 2015-10-29
-- 7       | 2015-10-30 | 2015-10-31

-- Example Output:
-- 2015-10-28 2015-10-29
-- 2015-10-30 2015-10-31
-- 2015-10-13 2015-10-15
-- 2015-10-01 2015-10-04

SELECT Start_Date, MIN(End_Date)                                                                 -- Pair each project start date with its nearest valid end date
FROM 
    (SELECT Start_Date FROM Projects WHERE Start_Date NOT IN (SELECT End_Date FROM Projects)) AS s, -- Subquery s: Start dates that are not end dates of any previous task
    (SELECT End_Date FROM Projects WHERE End_Date NOT IN (SELECT Start_Date FROM Projects)) AS e  -- Subquery e: End dates that are not start dates of any next task
WHERE Start_Date < End_Date                                                                      -- Ensure the project end date comes after the start date
GROUP BY Start_Date                                                                              -- Group by each unique project start date
ORDER BY DATEDIFF(MIN(End_Date), Start_Date) ASC, Start_Date ASC;                                -- Sort by total completion days (shortest first), then by Start_Date
