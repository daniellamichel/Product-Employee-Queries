SELECT *
FROM employees
WHERE managerid IN (
    SELECT empid
    FROM employees
    WHERE name = 'John'
);
