-- problem: 1934 confirmation rate
-- difficulty: medium
-- studysets: top-sql-50
-- url: https://leetcode.com/problems/confirmation-rate/
-- tags: left-join, aggregation, conditional-logic
select
    s.user_id,
    round(
        coalesce(
            count(
                case
                    when action = 'confirmed' then 1
                end
            )::numeric / nullif(count(c.user_id), 0),
            0
        ),
        2
    ) as confirmation_rate
from
    Signups as s
    left join Confirmations as c on s.user_id = c.user_id
group by
    s.user_id