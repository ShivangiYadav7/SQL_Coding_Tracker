-- Problem: Higher Than 75 Marks (HackerRank)
-- Goal: Query the Name of students who scored higher than 75 marks,
-- ordered by the last three characters of each name, and then by ascending ID.

SELECT name                             -- Select student names
FROM STUDENTS                           -- Specify the STUDENTS table
WHERE marks > 75                        -- Filter students with marks strictly greater than 75
ORDER BY RIGHT(name, 3), id ASC;        -- Primary sort: last 3 letters; Secondary sort: ascending ID
