SELECT name                     -- Select the 'name' column
FROM Employee                   -- Specify the 'Employee' table
WHERE salary > 2000             -- Filter employees earning more than 2000
  AND months < 10               -- Filter employees working for less than 10 months
ORDER BY employee_id ASC;       -- Sort the result in ascending order of employee_id
