-- problem: 0197 rising temperature 
-- difficulty: easy 
-- studysets: top-sql-50 
-- url: https://leetcode.com/problems/rising-temperature/ 
-- tags: self-join, date-comparison, filtering
select
    b.id
from
    Weather as a,
    Weather as b
where
    b.recordDate = a.recordDate + 1
    and b.temperature > a.temperature