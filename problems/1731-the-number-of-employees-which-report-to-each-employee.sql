-- problem: 1731 the number of employees which report to each employee
-- difficulty: easy
-- studysets: top-sql-50
-- url: https://leetcode.com/problems/the-number-of-employees-which-report-to-each-employee/
-- tags: self-join, grouping, aggregation, filtering
select
    e1.employee_id,
    e1.name,
    count(e2.employee_id) as reports_count,
    round(avg(e2.age)) as average_age
from
    Employees as e1
    inner join Employees as e2 on e1.employee_id = e2.reports_to
group by
    e1.employee_id,
    e1.name
order by
    e1.employee_id asc