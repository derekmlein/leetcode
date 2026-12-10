WITH a as (
SELECT id
    ,student
    ,COALESCE(lead(id, 1) OVER(ORDER BY id asc), id) as lead_id
    ,lag(id, 1) OVER(ORDER BY id asc) as lag_id
FROM SEAT
)
SELECT CASE WHEN id % 2 = 0 THEN lag_id ELSE lead_id END as id
    ,student
FROM a
ORDER BY 1;