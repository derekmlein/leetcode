WITH a AS (
SELECT d.name as Department
    ,e.name as Employee
    ,e.salary as Salary
    ,DENSE_RANK() OVER(PARTITION BY e.departmentId ORDER BY e.salary desc) as rnk
FROM Employee e
LEFT JOIN Department d
    ON e.departmentId=d.id
)
SELECT Department
    ,Employee
    ,Salary
FROM a
WHERE rnk <= 3;