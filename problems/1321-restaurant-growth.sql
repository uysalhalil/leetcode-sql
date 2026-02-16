-- problem: 1321 restaurant growth 
-- difficulty: medium
-- studysets: top-sql-50
-- url: https://leetcode.com/problems/restaurant-growth/
-- tags: window-functions, aggregation, ordering
select
    visited_on,
    sum(amount) over (
        order by
            visited_on rows between 6 preceding
            and current row
    ) as amount,
    round(
        avg(amount) over (
            order by
                visited_on rows between 6 preceding
                and current row
        ),
        2
    ) as average_amount
from
    (
        select
            visited_on,
            sum(amount) as amount
        from
            Customer
        group by
            visited_on
    )
order by
    visited_on
offset
    6