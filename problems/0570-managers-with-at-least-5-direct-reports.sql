-- problem: 0570 managers with at least 5 direct reports
-- difficulty: medium
-- studysets: top-sql-50
-- url: https://leetcode.com/problems/managers-with-at-least-5-direct-reports/
-- tags: aggregation, filtering, subquery
select
    name
from
    Employee
where
    id in (
        select
            managerId
        from
            Employee
        group by
            managerId
        having
            count(managerId) >= 5
    )