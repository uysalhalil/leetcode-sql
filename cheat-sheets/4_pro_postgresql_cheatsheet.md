# PostgreSQL Pro Cheat Sheet
For advanced users focusing on performance tuning, indexing strategy, partitioning, concurrency, and deep PostgreSQL internals.

---

# 1. Indexing Strategy

## 1.1 B‑Tree Index (default)
Best for equality and range queries.

```sql
CREATE INDEX idx_name ON table(column);
```

Used for:
- `=`, `<`, `>`, `<=`, `>=`
- ORDER BY
- DISTINCT

---

## 1.2 Hash Index
Optimized for equality only.

```sql
CREATE INDEX idx_hash ON table USING hash(column);
```

---

## 1.3 GIN Index (Generalized Inverted Index)
Best for:
- JSONB
- Arrays
- Full‑text search

```sql
CREATE INDEX idx_gin ON table USING gin(jsonb_column);
```

---

## 1.4 GiST Index
Spatial, geometric, fuzzy matching.

```sql
CREATE INDEX idx_gist ON table USING gist(geom_column);
```

---

## 1.5 BRIN Index (Block Range Index)
Best for very large, naturally ordered tables.

```sql
CREATE INDEX idx_brin ON table USING brin(timestamp_column);
```

---

# 2. Query Planning & EXPLAIN

## 2.1 Basic EXPLAIN
Shows query plan.

```sql
EXPLAIN SELECT * FROM employees;
```

---

## 2.2 EXPLAIN ANALYZE
Runs the query and shows actual timing.

```sql
EXPLAIN ANALYZE SELECT * FROM employees;
```

Look for:
- “Seq Scan” vs “Index Scan”
- Rows removed by filter
- Actual vs estimated rows
- Slow nodes (Sort, Hash Join, Nested Loop)

---

## 2.3 Forcing Index Use (not recommended)
```sql
SET enable_seqscan = OFF;
```

---

# 3. Vacuum, Autovacuum & Bloat

## 3.1 Manual VACUUM
```sql
VACUUM table_name;
```

## 3.2 VACUUM FULL (locks table)
```sql
VACUUM FULL table_name;
```

## 3.3 Analyze statistics
```sql
ANALYZE table_name;
```

## 3.4 Check table bloat (pgstattuple)
```sql
SELECT * FROM pgstattuple('table_name');
```

---

# 4. Transactions & Isolation Levels

## 4.1 Transaction Control
```sql
BEGIN;
-- queries
COMMIT;

ROLLBACK;
```

---

## 4.2 Isolation Levels
```sql
SET TRANSACTION ISOLATION LEVEL READ COMMITTED;
SET TRANSACTION ISOLATION LEVEL REPEATABLE READ;
SET TRANSACTION ISOLATION LEVEL SERIALIZABLE;
```

### Levels:
- **READ COMMITTED** - default
- **REPEATABLE READ** - prevents non‑repeatable reads
- **SERIALIZABLE** - strictest, may cause serialization failures

---

# 5. Locking & Deadlocks

## 5.1 Check active locks
```sql
SELECT * FROM pg_locks;
```

## 5.2 Detect blocking queries
```sql
SELECT blocked.pid AS blocked_pid,
       blocking.pid AS blocking_pid
FROM pg_locks blocked
JOIN pg_locks blocking
  ON blocked.transactionid = blocking.transactionid
WHERE NOT blocked.granted;
```

---

# 6. Partitioning

## 6.1 Range Partitioning
```sql
CREATE TABLE sales (
    id SERIAL,
    sale_date DATE
) PARTITION BY RANGE (sale_date);
```

```sql
CREATE TABLE sales_2024 PARTITION OF sales
FOR VALUES FROM ('2024-01-01') TO ('2025-01-01');
```

---

## 6.2 List Partitioning
```sql
CREATE TABLE events (
    id SERIAL,
    region TEXT
) PARTITION BY LIST (region);
```

```sql
CREATE TABLE events_us PARTITION OF events
FOR VALUES IN ('US');
```

---

## 6.3 Hash Partitioning
```sql
CREATE TABLE logs (
    id SERIAL,
    user_id INT
) PARTITION BY HASH (user_id);
```

---

# 7. Materialized Views (Advanced Use)

## 7.1 Create
```sql
CREATE MATERIALIZED VIEW mv_sales AS
SELECT * FROM sales;
```

## 7.2 Refresh
```sql
REFRESH MATERIALIZED VIEW mv_sales;
```

## 7.3 Refresh concurrently (requires unique index)
```sql
REFRESH MATERIALIZED VIEW CONCURRENTLY mv_sales;
```

---

# 8. PL/pgSQL - Server‑Side Functions

## 8.1 Basic Function
```sql
CREATE OR REPLACE FUNCTION add_numbers(a INT, b INT)
RETURNS INT AS $$
BEGIN
    RETURN a + b;
END;
$$ LANGUAGE plpgsql;
```

---

## 8.2 Function with variables & logic
```sql
CREATE OR REPLACE FUNCTION bonus(salary NUMERIC)
RETURNS NUMERIC AS $$
DECLARE
    result NUMERIC;
BEGIN
    result := salary * 0.10;
    RETURN result;
END;
$$ LANGUAGE plpgsql;
```

---

# 9. Connection Pooling & Concurrency

## 9.1 Recommended tools
- PgBouncer
- PgPool‑II

## 9.2 Check active connections
```sql
SELECT * FROM pg_stat_activity;
```

---

# 10. Performance Tuning Patterns

## 10.1 Avoid SELECT *
Specify columns.

## 10.2 Use proper indexes
Especially on:
- JOIN keys
- WHERE filters
- ORDER BY columns

## 10.3 Avoid functions on indexed columns
Bad:
```sql
WHERE LOWER(email) = 'x'
```

Good:
```sql
WHERE email_lower = 'x'
```

## 10.4 Use LIMIT with ORDER BY for pagination
```sql
SELECT *
FROM table
ORDER BY id
LIMIT 50 OFFSET 100;
```

---

# 11. Useful System Views

## 11.1 Table sizes
```sql
SELECT pg_size_pretty(pg_total_relation_size('table'));
```

## 11.2 Index usage
```sql
SELECT * FROM pg_stat_user_indexes;
```

## 11.3 Slow queries
```sql
SELECT * FROM pg_stat_statements ORDER BY total_time DESC;
```

---

# 12. Backup & Restore

## 12.1 Dump database
```bash
pg_dump dbname > backup.sql
```

## 12.2 Restore
```bash
psql dbname < backup.sql
```

---

# 13. Security Essentials

## 13.1 Create user
```sql
CREATE USER username WITH PASSWORD 'secret';
```

## 13.2 Grant privileges
```sql
GRANT SELECT, INSERT ON table TO username;
```

## 13.3 Revoke
```sql
REVOKE ALL ON table FROM username;
```

---

