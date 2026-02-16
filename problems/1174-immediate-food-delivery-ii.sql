-- problem: 1174 immediate food delivery ii
-- difficulty: medium
-- studysets: top-sql-50
-- url: https://leetcode.com/problems/immediate-food-delivery-ii/
-- tags: join, aggregation, conditional-logic
select
    round(
        100 * sum(
            case
                when order_date = customer_pref_delivery_date then 1
                else 0
            end
        )::numeric / count(*),
        2
    ) as immediate_percentage
from
    Delivery as d1
    join (
        select
            customer_id,
            min(order_date) as first_order_date
        from
            Delivery
        group by
            customer_id
    ) as d2 on d1.order_date = d2.first_order_date
    and d1.customer_id = d2.customer_id