-- problem: 1978 employees whose manager left the company
-- difficulty: easy
-- studysets: top-sql-50
-- url: https://leetcode.com/problems/employees-whose-manager-left-the-company/
-- tags: filtering, subquery, anti-join
select
    employee_id
from
    Employees
where
    salary < 30000
    and manager_id is not null
    and manager_id not in (
        select
            employee_id
        from
            Employees
    )
order by
    employee_id