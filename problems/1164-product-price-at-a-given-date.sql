-- problem: 1164 product price at a given date
-- difficulty: medium
-- studysets: top-sql-50
-- url: https://leetcode.com/problems/product-price-at-a-given-date/
-- tags: joins, grouping, filtering, coalesce
select
    p.product_id,
    coalesce(pr.price, 10) as price
from
    (
        select distinct
            product_id
        from
            Products
    ) as p
    left join (
        select
            p1.product_id,
            p1.new_price as price
        from
            Products p1
            join (
                select
                    product_id,
                    max(change_date) as last_date
                from
                    Products
                where
                    change_date <= '2019-08-16'::date
                group by
                    product_id
            ) as m on p1.product_id = m.product_id
            and p1.change_date = m.last_date
    ) as pr on p.product_id = pr.product_id