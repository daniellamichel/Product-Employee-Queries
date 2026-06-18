SELECT
    pname,
    price,
    ROUND((price * (1 + 0.0318))::numeric, 2) AS adjusted
FROM
    product
WHERE
    price IS NOT NULL
ORDER BY
    pname;
