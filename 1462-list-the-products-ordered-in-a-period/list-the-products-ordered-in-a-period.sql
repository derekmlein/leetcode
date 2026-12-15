SELECT p.product_name
    ,SUM(o.unit) as unit
FROM Products p
RIGHT JOIN Orders o
    ON p.product_id=o.product_id
WHERE order_date BETWEEN '2020-02-01' AND '2020-02-29'
GROUP BY 1
HAVING SUM(o.unit) > 99;