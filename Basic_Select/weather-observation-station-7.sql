-- Select unique city names that end with a vowel (a, e, i, o, u)
SELECT DISTINCT CITY
FROM STATION
-- '$' matches the end of the string, and '[aeiou]' matches any single vowel
WHERE CITY REGEXP '[aeiou]$';
