SELECT DISTINCT cname
FROM company
WHERE country = 'Japan'
  AND cname IN (
    SELECT manufacturer
    FROM product
    WHERE category = 'Photography'
  );
