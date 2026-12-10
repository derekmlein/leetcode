WITH a as (
SELECT product_id
    ,CASE WHEN change_date <= "2019-08-16" THEN change_date ELSE NULL END as last
    ,new_price
FROM Products
),
b as (
SELECT product_id
    ,last
    ,new_price
    ,ROW_NUMBER() OVER (PARTITION BY product_id ORDER BY last desc) as rn
FROM a
)
SELECT product_id
    ,CASE WHEN last <= "2019-08-16" THEN new_price ELSE 10 END as price
FROM b
WHERE rn=1;