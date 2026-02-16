-- problem: 1789 primary department for each employee
-- difficulty: easy
-- studysets: top-sql-50
-- url: https://leetcode.com/problems/primary-department-for-each-employee/
-- tags: filtering, grouping, conditional logic
select
    employee_id,
    department_id
from
    Employee
where
    primary_flag = 'Y'
    or employee_id in (
        select
            employee_id
        from
            Employee
        group by
            employee_id
        having
            count(*) = 1
    )