-- problem: 1378 replace employee id with the unique identifier
-- difficulty: easy
-- studysets: top-sql-50
-- url: https://leetcode.com/problems/replace-employee-id-with-the-unique-identifier/
-- tags: joins, right-join, null-handling
select
    e_uni.unique_id,
    e.name
from
    employeeuni e_uni
    right join employees e on e_uni.id = e.id