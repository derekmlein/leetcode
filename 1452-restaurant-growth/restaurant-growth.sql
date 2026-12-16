WITH days_agg AS (
SELECT visited_on
    ,SUM(amount) as day_amount
    ,RANK() OVER(ORDER BY visited_on asc) as day_rnk
FROM Customer
GROUP BY 1
ORDER BY 1
), window_func AS (
SELECT visited_on
    ,SUM(day_amount)OVER(ORDER BY visited_on rows between 6 preceding and current row) as amount
    ,ROUND(AVG(day_amount)OVER(ORDER BY visited_on rows between 6 preceding and current row),2) as average_amount
    ,day_rnk
FROM days_agg
)
SELECT visited_on
    ,amount
    ,average_amount
FROM window_func
WHERE day_rnk >= 7;