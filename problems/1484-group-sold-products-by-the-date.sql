-- problem: 1484 group sold products by the date 
-- difficulty: easy 
-- studysets: top-sql-50 
-- url: https://leetcode.com/problems/group-sold-products-by-the-date/ 
-- tags: grouping, aggregation, string_agg, distinct
select
    sell_date,
    count(distinct product) as num_sold,
    string_agg(
        distinct product,
        ','
        order by
            product
    ) as products
from
    Activities
group by
    sell_date