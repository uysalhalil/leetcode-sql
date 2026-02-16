-- problem: 0610 triangle judgement
-- difficulty: easy
-- studysets: top-sql-50
-- url: https://leetcode.com/problems/triangle-judgement/
-- tags: conditional-logic, case, filtering
select
    x,
    y,
    z,
    case
        when (x + y) > z
        and (x + z) > y
        and (y + z) > x then 'Yes'
        else 'No'
    end as triangle
from
    Triangle