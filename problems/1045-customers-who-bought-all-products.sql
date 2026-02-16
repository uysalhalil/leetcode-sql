-- problem: 1045 customers who bought all products
-- difficulty: medium
-- studysets: top-sql-50, database-quest
-- url: https://leetcode.com/problems/customers-who-bought-all-products/
-- tags: grouping, aggregation, filtering, subquery
select
    customer_id
from
    Customer as c
group by
    customer_id
having
    count(distinct c.product_key) = (
        select
            count(*)
        from
            Product as p
    )