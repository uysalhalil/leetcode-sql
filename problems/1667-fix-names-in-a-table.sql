-- problem: 1667 fix names in a table 
-- difficulty: easy
-- studysets: top-sql-50
-- url: https://leetcode.com/problems/fix-names-in-a-table/
-- tags: string-functions, formatting, ordering
select
    user_id,
    upper(left(name, 1)) || lower(right(name, length(name) -1)) as name
from
    Users
order by
    user_id asc