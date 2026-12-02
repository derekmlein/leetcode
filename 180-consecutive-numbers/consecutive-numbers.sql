WITH a as (
SELECT num
    ,CASE 
        WHEN num = (LAG(num) OVER (ORDER BY id)) AND num = (LEAD(num) OVER (ORDER BY id)) THEN 1 ELSE NULL END AS c
FROM Logs
)

SELECT DISTINCT num as ConsecutiveNums
FROM a
WHERE c IS NOT NULL;