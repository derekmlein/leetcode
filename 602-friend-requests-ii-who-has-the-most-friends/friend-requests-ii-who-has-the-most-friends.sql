WITH a AS (
SELECT DISTINCT accepter_id as id
    ,COUNT(accepter_id) as num
FROM requestaccepted
GROUP BY 1
UNION ALL
SELECT DISTINCT requester_id as id
    ,COUNT(requester_id) as num
FROM requestaccepted
GROUP BY 1
)
SELECT id
    ,SUM(num) as num
FROM a
GROUP BY 1
ORDER BY 2 desc
LIMIT 1;