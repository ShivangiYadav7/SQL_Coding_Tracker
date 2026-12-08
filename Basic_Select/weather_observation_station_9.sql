SELECT DISTINCT CITY
FROM STATION
-- 'NOT REGEXP' excludes cities starting ('^') with any vowel ('[aeiou]')
WHERE CITY NOT REGEXP '^[aeiou]';
