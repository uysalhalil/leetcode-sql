-- problem: 0185 department top three salaries 
-- difficulty: hard
-- studysets: top-sql-50
-- url: https://leetcode.com/problems/department-top-three-salaries/
-- tags: window-functions, joins, ranking, filtering
select
    Department,
    Employee,
    Salary
from
    (
        select
            e.name as Employee,
            e.salary as Salary,
            d.name as Department,
            dense_rank() over (
                partition by
                    d.name
                order by
                    e.salary desc
            ) as rnk
        from
            Employee as e
            inner join Department as d on e.departmentId = d.id
    )
where
    rnk in (1, 2, 3)