-- problem: 0180 consecutive numbers
-- difficulty: medium
-- studysets: top-sql-50, database-quest
-- url: https://leetcode.com/problems/consecutive-numbers/
-- tags: window-functions, filtering, pattern-detection
select distinct
    num as ConsecutiveNums
from
    (
        select
            num,
            lag(num, 1) over (
                order by
                    id
            ) as lag1,
            lag(num, 2) over (
                order by
                    id
            ) as lag2
        from
            Logs
    )
where
    num = lag1
    and lag1 = lag2