-- problem: 0619 biggest single number
-- difficulty: easy
-- studysets: top-sql-50
-- url: https://leetcode.com/problems/biggest-single-number/
-- tags: aggregation, grouping, filtering
select
    max(num) as num
from
    (
        select
            num
        from
            MyNumbers
        group by
            num
        having
            count(num) = 1
    )