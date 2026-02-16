-- problem: 0620 not boring movies
-- difficulty: easy
-- studysets: top-sql-50, database-quest
-- url: https://leetcode.com/problems/not-boring-movies/
-- tags: filtering, ordering
select
    *
from
    Cinema
where
    (id % 2 = 1)
    and (description != 'boring')
order by
    rating desc