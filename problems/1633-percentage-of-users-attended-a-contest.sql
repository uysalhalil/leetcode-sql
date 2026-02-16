-- problem: 1633 percentage of users attended a contest
-- difficulty: easy
-- studysets: top-sql-50
-- url: https://leetcode.com/problems/percentage-of-users-attended-a-contest/
-- tags: aggregation, subquery, ordering
select
    contest_id,
    round(
        100 * count(contest_id)::numeric / (
            select
                count(user_id)
            from
                Users
        ),
        2
    ) as percentage
from
    Register
group by
    contest_id
order by
    percentage desc,
    contest_id asc