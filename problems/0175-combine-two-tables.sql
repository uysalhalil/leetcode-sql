-- problem: 0175 combine two tables 
-- difficulty: easy 
-- studysets: database-quest
-- url: https://leetcode.com/problems/combine-two-tables/ 
-- tags: joins, left-join, basic-select
select
    p.firstName,
    p.lastName,
    a.city,
    a.state
from
    Person as p
    left join Address as a on p.personId = a.personId