-- problem: 1251 average selling price
-- difficulty: easy
-- studysets: top-sql-50
-- url: https://leetcode.com/problems/average-selling-price/
-- tags: left-join, aggregation, date-range
select
    p.product_id,
    coalesce(
        round(
            sum(p.price * u.units)::numeric / nullif(sum(u.units)::numeric, 0),
            2
        ),
        0
    ) as average_price
from
    Prices as p
    left outer join UnitsSold as u on p.product_id = u.product_id
    and (
        u.purchase_date between p.start_date and p.end_date
    )
group by
    p.product_id