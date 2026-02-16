# PostgreSQL Intermediate Cheat Sheet
For learners who understand basic SELECT/WHERE and want to work with relationships, grouping, and more complex logic.

---

## 1. INNER JOIN - Match rows between tables

### Description
Returns rows where both tables have matching values.

### Syntax
```sql
SELECT t1.column, t2.column
FROM table1 t1
INNER JOIN table2 t2
    ON t1.key = t2.key;
```

### Example
```sql
SELECT e.first_name, d.department_name
FROM employees e
INNER JOIN departments d
    ON e.department_id = d.id;
```

---

## 2. LEFT JOIN - Keep all rows from the left table

### Description
Returns all rows from the left table, even if there is no match on the right.

### Syntax
```sql
SELECT columns
FROM table1
LEFT JOIN table2
    ON table1.key = table2.key;
```

### Example
```sql
SELECT e.first_name, d.department_name
FROM employees e
LEFT JOIN departments d
    ON e.department_id = d.id;
```

---

## 3. RIGHT JOIN - Keep all rows from the right table

### Description
Opposite of LEFT JOIN.

### Syntax
```sql
SELECT columns
FROM table1
RIGHT JOIN table2
    ON table1.key = table2.key;
```

### Example
```sql
SELECT e.first_name, d.department_name
FROM employees e
RIGHT JOIN departments d
    ON e.department_id = d.id;
```

---

## 4. FULL OUTER JOIN - Keep all rows from both tables

### Description
Returns all rows from both tables, matching where possible.

### Syntax
```sql
SELECT columns
FROM table1
FULL OUTER JOIN table2
    ON table1.key = table2.key;
```

### Example
```sql
SELECT e.first_name, d.department_name
FROM employees e
FULL OUTER JOIN departments d
    ON e.department_id = d.id;
```

---

## 5. GROUP BY - Aggregate rows

### Description
Groups rows so aggregate functions apply per group.

### Syntax
```sql
SELECT column, AGG_FUNCTION(column)
FROM table_name
GROUP BY column;
```

### Example
```sql
SELECT department, COUNT(*) AS employee_count
FROM employees
GROUP BY department;
```

---

## 6. HAVING - Filter groups (not rows)

### Description
Used after GROUP BY to filter aggregated results.

### Syntax
```sql
SELECT column, AGG_FUNCTION(column)
FROM table_name
GROUP BY column
HAVING AGG_FUNCTION(column) condition;
```

### Example
```sql
SELECT department, COUNT(*) AS employee_count
FROM employees
GROUP BY department
HAVING COUNT(*) > 10;
```

---

## 7. Subqueries - Query inside a query

### Description
A SELECT statement used inside another query.

### Syntax
```sql
SELECT columns
FROM table
WHERE column IN (SELECT column FROM other_table);
```

### Example
```sql
SELECT first_name
FROM employees
WHERE department_id IN (
    SELECT id
    FROM departments
    WHERE location = 'Boston'
);
```

---

## 8. EXISTS - Check if a subquery returns rows

### Description
Returns TRUE if the subquery returns at least one row.

### Syntax
```sql
SELECT columns
FROM table
WHERE EXISTS (SELECT 1 FROM other_table WHERE condition);
```

### Example
```sql
SELECT department_name
FROM departments d
WHERE EXISTS (
    SELECT 1
    FROM employees e
    WHERE e.department_id = d.id
);
```

---

## 9. Handling NULL - IS NULL / IS NOT NULL

### Description
NULL cannot be compared with = or !=.

### Syntax
```sql
WHERE column IS NULL;
WHERE column IS NOT NULL;
```

### Example
```sql
SELECT *
FROM employees
WHERE manager_id IS NULL;
```

---

## 10. COALESCE - Replace NULL with a value

### Description
Returns the first non‑NULL value.

### Syntax
```sql
COALESCE(column, default_value)
```

### Example
```sql
SELECT first_name, COALESCE(phone, 'No phone') AS phone_number
FROM employees;
```

---

## 11. CASE - Conditional logic

### Description
SQL’s version of IF/ELSE.

### Syntax
```sql
CASE
    WHEN condition THEN value
    ELSE value
END
```

### Example
```sql
SELECT first_name,
       CASE
           WHEN salary > 80000 THEN 'High'
           WHEN salary > 50000 THEN 'Medium'
           ELSE 'Low'
       END AS salary_level
FROM employees;
```

---

## 12. UNION vs UNION ALL

### Description
Combine results from multiple queries.

### UNION
Removes duplicates.

### UNION ALL
Keeps duplicates.

### Syntax
```sql
SELECT columns FROM table1
UNION
SELECT columns FROM table2;
```

### Example
```sql
SELECT city FROM customers
UNION
SELECT city FROM suppliers;
```

---

## 13. ORDER OF EXECUTION (Important!)

SQL does **not** run in the order you write it.

Actual order:

1. FROM  
2. JOIN  
3. WHERE  
4. GROUP BY  
5. HAVING  
6. SELECT  
7. ORDER BY  
8. LIMIT  

---

