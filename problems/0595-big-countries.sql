-- problem: 0595 big countries
-- difficulty: easy
-- studysets: top-sql-50
-- url: https://leetcode.com/problems/big-countries/
-- tags: filtering, comparison
select
    name,
    population,
    area
from
    world
where
    area >= 3000000
    or population >= 25000000;