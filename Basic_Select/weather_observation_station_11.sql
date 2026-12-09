-- Problem: Weather Observation Station 11 (HackerRank)
-- Goal: Query distinct CITY names that either do not start with a vowel OR do not end with a vowel.

SELECT DISTINCT CITY                    -- Select unique city names to avoid duplicates
FROM STATION                            -- Specify the table name
WHERE CITY NOT REGEXP '^[aeiou]'        -- Check if CITY does NOT start (^) with a vowel
   OR CITY NOT REGEXP '[aeiou]$';       -- OR check if CITY does NOT end ($) with a vowel
