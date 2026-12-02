WITH f as (
SELECT player_id
    ,MIN(event_date) as first_day
FROM Activity
GROUP BY player_id
ORDER BY player_id asc
)

SELECT 
    ROUND(COUNT(CASE WHEN DATEDIFF(a.event_date, f.first_day) = 1 then 1 ELSE NULL END) / COUNT(DISTINCT a.player_id), 2) as fraction
FROM Activity as a
LEFT JOIN f on f.player_id = a.player_id;