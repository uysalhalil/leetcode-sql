-- problem: 0176 second highest salary 
-- difficulty: medium 
-- studysets: top-sql-50 
-- url: https://leetcode.com/problems/second-highest-salary/ 
-- tags: window-functions, ranking, filtering, coalesce
select
    coalesce(
        (
            select
                salary
            from
                (
                    select
                        salary,
                        dense_rank() over (
                            order by
                                salary desc
                        ) as rnk
                    from
                        Employee
                )
            where
                rnk = 2
            limit
                1
        ),
        null
    ) as SecondHighestSalary