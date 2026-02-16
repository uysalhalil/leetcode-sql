-- problem: 1068 product sales analysis i
-- difficulty: easy
-- studysets: top-sql-50
-- url: https://leetcode.com/problems/product-sales-analysis-i/
-- tags: joins, basic-select
select
    p.product_name,
    s.year,
    s.price
from
    sales s
    left join product p on s.product_id = p.product_id