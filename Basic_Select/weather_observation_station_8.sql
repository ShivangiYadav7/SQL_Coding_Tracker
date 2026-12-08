-- Problem: Weather Observation Station 8 (HackerRank)
-- Query unique city names that both start and end with a vowel (a, e, i, o, u)

SELECT DISTINCT CITY
FROM STATION
-- '^' checks the first character, '.*' allows any characters in between, and '$' checks the last character
WHERE CITY REGEXP '^[aeiou].*[aeiou]$';
