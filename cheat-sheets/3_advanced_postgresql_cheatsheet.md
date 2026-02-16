# PostgreSQL Advanced Cheat Sheet
For learners who understand JOINs, GROUP BY, and subqueries, and want to master CTEs, window functions, advanced expressions, and powerful built‑in functions.

---

## 1. CTEs (WITH) - Common Table Expressions

### Description
Temporary named result sets used to structure complex queries.

### Syntax
```sql
WITH cte_name AS (
    SELECT ...
)
SELECT *
FROM cte_name;
```

### Example
```sql
WITH high_salary AS (
    SELECT first_name, salary
    FROM employees
    WHERE salary > 80000
)
SELECT *
FROM high_salary;
```

---

## 2. Recursive CTEs - Hierarchical queries

### Description
Used for tree structures (org charts, folder paths, etc.).

### Syntax
```sql
WITH RECURSIVE cte_name AS (
    SELECT ...         -- anchor
    UNION ALL
    SELECT ...         -- recursive step
)
SELECT * FROM cte_name;
```

### Example
```sql
WITH RECURSIVE employee_tree AS (
    SELECT id, manager_id, first_name
    FROM employees
    WHERE manager_id IS NULL

    UNION ALL

    SELECT e.id, e.manager_id, e.first_name
    FROM employees e
    JOIN employee_tree t
        ON e.manager_id = t.id
)
SELECT * FROM employee_tree;
```

---

## 3. Window Functions - Row‑aware analytics

### Description
Perform calculations across a “window” of rows without collapsing them.

### Syntax
```sql
FUNCTION() OVER (
    PARTITION BY column
    ORDER BY column
)
```

### Example: Ranking
```sql
SELECT first_name, salary,
       RANK() OVER (ORDER BY salary DESC) AS salary_rank
FROM employees;
```

### Example: Running total
```sql
SELECT order_id, amount,
       SUM(amount) OVER (ORDER BY order_id) AS running_total
FROM orders;
```

---

## 4. Advanced Window Frames

### Description
Control which rows are included in the window.

### Syntax
```sql
SUM(column) OVER (
    ORDER BY column
    ROWS BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW
)
```

### Example
```sql
SELECT order_id, amount,
       SUM(amount) OVER (
           ORDER BY order_id
           ROWS BETWEEN 2 PRECEDING AND CURRENT ROW
       ) AS last_3_orders_sum
FROM orders;
```

---

## 5. DISTINCT ON - PostgreSQL‑specific row selection

### Description
Return the first row per group based on ORDER BY.

### Syntax
```sql
SELECT DISTINCT ON (column) *
FROM table
ORDER BY column, sort_column;
```

### Example
```sql
SELECT DISTINCT ON (department) *
FROM employees
ORDER BY department, salary DESC;
```

---

## 6. Advanced CASE Expressions

### Description
Conditional logic inside SELECT, ORDER BY, GROUP BY.

### Example
```sql
SELECT first_name,
       CASE
           WHEN salary >= 100000 THEN 'Executive'
           WHEN salary >= 70000 THEN 'Senior'
           ELSE 'Junior'
       END AS level
FROM employees;
```

---

## 7. Advanced Text Functions

### Common Functions
| Function | Purpose |
|----------|---------|
| `LOWER()` | lowercase |
| `UPPER()` | uppercase |
| `INITCAP()` | capitalize words |
| `SPLIT_PART(text, delimiter, index)` | split string |
| `POSITION(sub IN text)` | substring position |
| `REGEXP_REPLACE()` | regex replace |
| `REGEXP_MATCHES()` | regex extract |

### Example
```sql
SELECT email,
       SPLIT_PART(email, '@', 1) AS username
FROM employees;
```

---

## 8. Advanced Date/Time Functions

### Common Functions
| Function | Purpose |
|----------|---------|
| `NOW()` | current timestamp |
| `AGE(date1, date2)` | difference |
| `DATE_TRUNC('unit', timestamp)` | truncate |
| `EXTRACT(unit FROM timestamp)` | extract part |

### Example
```sql
SELECT order_id,
       DATE_TRUNC('month', order_date) AS order_month
FROM orders;
```

---

## 9. JSON Functions - PostgreSQL strength

### Description
PostgreSQL has first‑class JSON support.

### Syntax
```sql
json_column -> 'key'         -- JSON object
json_column ->> 'key'        -- text value
json_column #> '{path}'      -- nested
json_column #>> '{path}'     -- nested text
```

### Example
```sql
SELECT
    data ->> 'name' AS name,
    data -> 'address' ->> 'city' AS city
FROM customers;
```

---

## 10. ARRAY Functions

### Description
PostgreSQL supports true array types.

### Example
```sql
SELECT
    skills,
    skills[1] AS first_skill,
    array_length(skills, 1) AS skill_count
FROM employees;
```

---

## 11. LATERAL Joins - Row‑by‑row subqueries

### Description
Allows a subquery to reference columns from the current row.

### Syntax
```sql
SELECT *
FROM table1 t1
CROSS JOIN LATERAL (
    SELECT ...
) sub;
```

### Example
```sql
SELECT e.first_name, s.skill
FROM employees e
CROSS JOIN LATERAL unnest(e.skills) AS s(skill);
```

---

## 12. Materialized Views

### Description
Stored query results that can be refreshed.

### Syntax
```sql
CREATE MATERIALIZED VIEW view_name AS
SELECT ...;

REFRESH MATERIALIZED VIEW view_name;
```

---

## 13. Query Performance Basics

### EXPLAIN
```sql
EXPLAIN SELECT * FROM employees;
```

### EXPLAIN ANALYZE
```sql
EXPLAIN ANALYZE SELECT * FROM employees;
```

### Index creation
```sql
CREATE INDEX idx_emp_dept
ON employees(department_id);
```

---