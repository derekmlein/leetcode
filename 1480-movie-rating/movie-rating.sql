WITH top_user AS (
SELECT u.name as results
FROM MovieRating r
LEFT JOIN Users u ON u.user_id = r.user_id
GROUP BY r.user_id
ORDER BY COUNT(r.user_id) desc, u.name asc
LIMIT 1
),
top_movie as (
SELECT m.title as results
FROM MovieRating r
LEFT JOIN Movies m ON m.movie_id = r.movie_id
WHERE DATE_FORMAT(r.created_at, '%Y-%m-01') = '2020-02-01'
GROUP BY r.movie_id
ORDER BY AVG(r.rating) desc, m.title asc
LIMIT 1
)
SELECT * FROM top_user
UNION ALL
SELECT * FROM top_movie;