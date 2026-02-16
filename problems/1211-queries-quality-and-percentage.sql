-- problem: 1211 queries quality and percentage
-- difficulty: easy
-- studysets: top-sql-50
-- url: https://leetcode.com/problems/queries-quality-and-percentage/
-- tags: aggregation, conditional-logic
select
    q1.query_name,
    round(avg(q1.rating::numeric / q1.position), 2) as quality,
    round(
        100 * sum(
            case
                when q1.rating < 3 then 1
                else 0
            end
        )::numeric / count(*)::numeric,
        2
    ) as poor_query_percentage
from
    Queries as q1
group by
    q1.query_name