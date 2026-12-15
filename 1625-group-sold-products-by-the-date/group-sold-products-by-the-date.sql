SELECT sell_date
    ,COUNT(DISTINCT product) as num_sold
    ,GROUP_CONCAT(DISTINCT product ORDER BY product asc SEPARATOR ',') as products
FROM Activities
GROUP BY 1;