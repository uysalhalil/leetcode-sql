-- problem: 1070 product sales analysis iii
-- difficulty: medium
-- studysets: top-sql-50
-- url: https://leetcode.com/problems/product-sales-analysis-iii/
-- tags: inner-join, aggregation, filtering
select
    s1.product_id,
    s1.year as first_year,
    s1.quantity,
    s1.price
from
    Sales as s1
    inner join (
        select
            product_id,
            min(year) as year
        from
            Sales
        group by
            product_id
    ) as s2 on s1.product_id = s2.product_id
    and s1.year = s2.year