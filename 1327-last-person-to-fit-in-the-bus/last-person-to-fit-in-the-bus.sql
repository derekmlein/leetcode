WITH a as (
SELECT *
    ,SUM(weight) OVER(ORDER BY turn) as total_weight
FROM Queue
), b as (
SELECT *
FROM a
WHERE total_weight <= 1000
)
SELECT person_name
FROM b
WHERE turn = (SELECT MAX(turn) FROM b);