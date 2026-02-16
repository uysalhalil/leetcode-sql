-- problem: 0584 find customer referee
-- difficulty: easy
-- studysets: top-sql-50, database-quest
-- url: https://leetcode.com/problems/find-customer-referee/
-- tags: filtering, null-handling
select
    name
from
    Customer
where
    referee_id is null
    or referee_id != 2