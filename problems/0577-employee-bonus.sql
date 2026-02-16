-- problem: 0577 employee bonus
-- difficulty: easy
-- studysets: top-sql-50
-- url: https://leetcode.com/problems/employee-bonus/
-- tags: left-join, filtering, null-handling
select
    e.name,
    b.bonus
from
    Employee as e
    left outer join Bonus as b on e.empId = b.empId
where
    b.bonus is null
    or b.bonus < 1000