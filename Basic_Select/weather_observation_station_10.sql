SELECT DISTINCT CITY
FROM STATION
-- 'NOT REGEXP' excludes cities ending ('$') with any vowel ('[AEIOU]')
WHERE CITY NOT REGEXP '[AEIOU]$';
