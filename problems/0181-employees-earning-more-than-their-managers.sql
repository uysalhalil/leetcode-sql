-- problem: 181 employees earning more than their managers 
-- difficulty: easy 
-- studysets: database-quest 
-- url: https://leetcode.com/problems/employees-earning-more-than-their-managers/ 
-- tags: self-join, comparison, filtering
select
    name as Employee
from
    Employee as e1
where
    salary > (
        select
            salary
        from
            Employee as e2
        where
            e2.id in (e1.managerId)
    )