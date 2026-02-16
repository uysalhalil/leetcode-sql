-- problem: 1327 list the products ordered in a period 
-- difficulty: easy 
-- studysets: top-sql-50 
-- url: https://leetcode.com/problems/list-the-products-ordered-in-a-period/ 
-- tags: joins, grouping, filtering, date-range
select
    p.product_name,
    sum(o.unit) as unit
from
    Orders as o
    join Products as p on o.product_id = p.product_id
where
    order_date >= '2020-02-01'
    and order_date < '2020-03-01'
group by
    o.product_id,
    p.product_name
having
    sum(o.unit) >= 100