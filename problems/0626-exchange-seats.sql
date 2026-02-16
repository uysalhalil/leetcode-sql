-- problem: 0626 exchange seats 
-- difficulty: medium
-- studysets: top-sql-50
-- url: https://leetcode.com/problems/exchange-seats/
-- tags: case, ordering, modulo, conditional-logic
select
    case
        when id % 2 = 1
        and id < (
            select
                max(id)
            from
                Seat
        ) then id + 1
        when id % 2 = 0 then id - 1
        else id
    end as id,
    student
from
    Seat
order by
    id