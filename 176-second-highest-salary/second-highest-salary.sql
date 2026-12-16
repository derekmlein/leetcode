WITH a AS (
SELECT *
    ,dense_rank()OVER(ORDER BY salary desc) as rnk
FROM Employee
)
SELECT (
    SELECT salary 
    FROM a
    WHERE rnk=2
    LIMIT 1) as SecondHighestSalary;