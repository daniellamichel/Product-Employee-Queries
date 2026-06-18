# SQL Data Analysis Portfolio — Product & Employee Queries

A collection of PostgreSQL queries written against a relational product-sales database, demonstrating practical SQL skills across data retrieval, filtering, aggregation, schema modification, and constraint reasoning.

---

## Highlights

- 💰 **Real-world financial calculation** — inflation-adjusted pricing with rounding and NULL handling
- 🔍 **Subquery design** — nested queries for cross-table filtering without explicit joins
- 🏗️ **Schema modification** — live `ALTER TABLE` to extend a production-style schema
- 🧠 **NULL logic mastery** — three-valued Boolean evaluation under SQL's NULL semantics
- 🔑 **Constraint reasoning** — primary key and foreign key behavior under DML operations

---

## Tech Stack

| Layer | Technology |
|---|---|
| Database | PostgreSQL |
| Query Language | SQL (DDL + DML) |
| Concepts | Filtering, Sorting, Subqueries, Schema Alteration, NULL semantics |

---

## Database Schema

Queries run against a `project_sales` database with the following relevant tables:

```
product
├── pname        VARCHAR   (product name)
├── price        NUMERIC
├── category     VARCHAR
└── manufacturer VARCHAR   (FK → company.cname)

company
├── cname        VARCHAR   (PK)
└── country      VARCHAR

employees
├── empid        INTEGER   (PK)
├── name         VARCHAR
└── managerid    INTEGER   (FK → employees.empid, self-referential)

projects
├── pname        VARCHAR
└── assign_date  DATE      (added via Q6)
```

---

## Queries

### Q1 — Inflation-Adjusted Pricing

Retrieves all product names, original prices, and prices adjusted for a 3.18% inflation rate. Rounds to two decimal places, excludes NULL prices, and sorts alphabetically.

```sql
SELECT
    pname,
    price,
    ROUND((price * (1 + 0.0318))::numeric, 2) AS adjusted
FROM product
WHERE price IS NOT NULL
ORDER BY pname;
```

> Demonstrates: computed columns, type casting, `ROUND()`, `WHERE` NULL filtering, `ORDER BY`

---

### Q2 — Multi-Column Sort

Returns product names and prices sorted first by manufacturer alphabetically, then by descending price within each manufacturer.

```sql
SELECT
    pname,
    price
FROM product
ORDER BY manufacturer, price DESC;
```

> Demonstrates: multi-column `ORDER BY`, mixed sort directions

---

### Q3 — Subquery Cross-Table Filter

Retrieves distinct company names based in Japan that manufacture Photography products — using a subquery instead of a join.

```sql
SELECT DISTINCT cname
FROM company
WHERE country = 'Japan'
  AND cname IN (
    SELECT manufacturer
    FROM product
    WHERE category = 'Photography'
  );
```

> Demonstrates: `DISTINCT`, `IN` subquery, cross-table filtering, deduplication

---

### Q4 — Self-Referential Subquery

Retrieves all employees managed by 'John' using a subquery on the same table to first resolve John's employee ID.

```sql
SELECT *
FROM employees
WHERE managerid IN (
    SELECT empid
    FROM employees
    WHERE name = 'John'
);
```

> Demonstrates: self-referential table queries, nested `IN` subquery, hierarchical data traversal

---

### Q5 — Pattern Matching

Retrieves all employees whose name begins with the letter 'J' using a `LIKE` pattern.

```sql
SELECT *
FROM employees
WHERE name LIKE 'J%';
```

> Demonstrates: `LIKE` operator, wildcard pattern matching

---

### Q6 — Schema Alteration

Adds a new `assign_date` column of type `DATE` to the projects table without disrupting existing data.

```sql
ALTER TABLE projects
ADD COLUMN assign_date DATE;
```

> Demonstrates: `ALTER TABLE`, non-destructive schema modification, DDL

---

### Q7 — NULL Boolean Logic

Evaluates the expression `x > 3 AND (y = 1 OR z <= 5)` across four input combinations, applying SQL's three-valued logic (TRUE / FALSE / NULL).

```sql
SELECT NULL AS answer1, true AS answer2, false AS answer3, NULL AS answer4;
```

| Input | Expression | Result |
|---|---|---|
| x=4, y=NULL, z=8 | `true AND (NULL OR false)` | NULL |
| x=4, y=NULL, z=0 | `true AND (NULL OR true)` | true |
| x=2, y=1, z=NULL | `false AND (true OR NULL)` | false |
| x=NULL, y=1, z=5 | `NULL AND (true OR true)` | NULL |

> Demonstrates: SQL three-valued logic, NULL propagation, short-circuit evaluation

---

### Q8 — Constraint Reasoning

Evaluates four true/false statements about primary key and foreign key constraint behavior under SQL DML operations.

```sql
SELECT false AS answer1, true AS answer2, false AS answer3, true AS answer4;
```

| Statement | Answer | Reasoning |
|---|---|---|
| A primary key attribute can be NULL | false | PKs require NOT NULL by definition |
| A foreign key attribute can be NULL | true | FKs allow NULL unless explicitly constrained |
| DELETE can violate a primary key constraint | false | Deleting a row can't duplicate a PK |
| DELETE can violate a foreign key constraint | true | Deleting a referenced row breaks FK integrity |

> Demonstrates: relational integrity rules, constraint behavior, DML side effects

---

## Setup

### Prerequisites
- PostgreSQL installed and running

### Load the schema and run queries
```bash
psql -U postgres -c "CREATE DATABASE project_sales;"
psql -U postgres -d project_sales -f project_sales.sql
psql -U postgres -d project_sales -f Q1.sql
```
