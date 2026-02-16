-- problem: 1204 last person to fit in the bus
-- difficulty: medium
-- studysets: top-sql-50
-- url: https://leetcode.com/problems/last-person-to-fit-in-the-bus/
-- tags: window-functions, ordering, filtering
select
    person_name
from
    (
        select
            person_name,
            sum(weight) over (
                order by
                    turn
            ) as w
        from
            Queue
    )
where
    w <= 1000
order by
    w desc
limit
    1