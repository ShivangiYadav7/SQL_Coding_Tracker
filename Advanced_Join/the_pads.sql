-- Problem: The PADS (HackerRank - SQL)
-- Language: MySQL

-- Query 1: List all names alphabetically followed by the first letter of their occupation in parentheses
SELECT CONCAT(Name, '(', LEFT(Occupation, 1), ')')
FROM OCCUPATIONS
ORDER BY Name ASC;

-- Query 2: Count occurrences of each occupation, format in lowercase, and sort by count then alphabetically
SELECT CONCAT('There are a total of ', COUNT(Occupation), ' ', LOWER(Occupation), 's.')
FROM OCCUPATIONS
GROUP BY Occupation
ORDER BY COUNT(Occupation) ASC, Occupation ASC;
