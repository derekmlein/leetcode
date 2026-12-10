DELETE FROM Person
WHERE id IN (
    SELECT id
    FROM(SELECT id 
            ,email
            ,RANK() OVER(PARTITION BY email ORDER BY id asc) as dup
        FROM Person
        ) as a
    WHERE a.dup > 1);