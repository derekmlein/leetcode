WITH Insurance_Counts AS (
SELECT *
    ,COUNT(pid)OVER(PARTITION BY tiv_2015) as tiv_count
    ,COUNT(pid)OVER(PARTITION BY CONCAT_WS('-', CAST(lat as char), CAST(lon as char))) as lat_lon_count
FROM Insurance
)
SELECT ROUND(SUM(tiv_2016),2) as tiv_2016
FROM Insurance_Counts
WHERE tiv_count > 1
AND lat_lon_count = 1;