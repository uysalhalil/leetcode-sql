-- problem: 1075 project employees i
-- difficulty: easy
-- studysets: top-sql-50
-- url: https://leetcode.com/problems/project-employees-i/
-- tags: inner-join, aggregation
select
    p.project_id,
    round(avg(experience_years), 2) as average_years
from
    Project as p
    inner join Employee as e on p.employee_id = e.employee_id
group by
    project_id