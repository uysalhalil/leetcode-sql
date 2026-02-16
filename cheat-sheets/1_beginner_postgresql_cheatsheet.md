# PostgreSQL Beginner Cheat Sheet

## 1. SELECT - Retrieve columns from a table

### Description
Reads data from a table. You specify which columns you want.

### Syntax
```sql
SELECT column1, column2
FROM table_name;
```

### Example
```sql
SELECT first_name, last_name
FROM employees;
```

---

## 2. WHERE - Filter rows

### Description
Filters rows based on a condition.

### Syntax
```sql
SELECT columns
FROM table_name
WHERE condition;
```

### Example
```sql
SELECT *
FROM employees
WHERE department = 'Sales';
```

---

## 3. ORDER BY - Sort results

### Description
Sorts rows in ascending (ASC) or descending (DESC) order.

### Syntax
```sql
SELECT columns
FROM table_name
ORDER BY column [ASC|DESC];
```

### Example
```sql
SELECT first_name, salary
FROM employees
ORDER BY salary DESC;
```

---

## 4. LIMIT - Restrict number of rows

### Description
Controls how many rows are returned.

### Syntax
```sql
SELECT columns
FROM table_name
LIMIT number;
```

### Example
```sql
SELECT *
FROM employees
LIMIT 5;
```

---

## 5. DISTINCT - Remove duplicates

### Description
Returns unique values from a column.

### Syntax
```sql
SELECT DISTINCT column
FROM table_name;
```

### Example
```sql
SELECT DISTINCT department
FROM employees;
```

---

## 6. Comparison Operators

| Operator | Meaning |
|---------|---------|
| =       | equal |
| <> or != | not equal |
| >       | greater than |
| <       | less than |
| >=      | greater or equal |
| <=      | less or equal |

### Example
```sql
SELECT *
FROM employees
WHERE salary > 50000;
```

---

## 7. AND / OR / NOT - Combine conditions

### Syntax
```sql
WHERE condition1 AND condition2;
WHERE condition1 OR condition2;
WHERE NOT condition;
```

### Example
```sql
SELECT *
FROM employees
WHERE department = 'IT'
  AND salary > 70000;
```

---

## 8. LIKE - Pattern matching

### Wildcards
- % = any number of characters  
- _ = exactly one character  

### Syntax
```sql
WHERE column LIKE pattern;
```

### Example
```sql
SELECT *
FROM employees
WHERE email LIKE '%@company.com';
```

---

## 9. IN - Match against a list

### Syntax
```sql
WHERE column IN (value1, value2, ...);
```

### Example
```sql
SELECT *
FROM employees
WHERE department IN ('HR', 'Finance', 'IT');
```

---

## 10. BETWEEN - Range filtering

### Syntax
```sql
WHERE column BETWEEN low AND high;
```

### Example
```sql
SELECT *
FROM employees
WHERE salary BETWEEN 50000 AND 80000;
```

---

## 11. Basic Aggregate Functions

| Function | Purpose |
|----------|----------|
| COUNT() | Count rows |
| MIN() | Minimum value |
| MAX() | Maximum value |
| AVG() | Average value |
| SUM() | Sum of values |

### Example
```sql
SELECT COUNT(*) AS total_employees
FROM employees;
```

---

## 12. Aliases (AS)

### Syntax
```sql
SELECT column AS alias
FROM table_name;
```

### Example
```sql
SELECT salary AS monthly_salary
FROM employees;
```

---

## 13. Comments

### Syntax
```sql
-- Single-line comment

/* Multi-line
   comment */
```

### Example
```sql
-- Get all employees
SELECT *
FROM employees;
```

---
