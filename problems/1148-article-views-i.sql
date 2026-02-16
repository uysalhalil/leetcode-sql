-- problem: 1148 article views i
-- difficulty: easy
-- studysets: top-sql-50
-- url: https://leetcode.com/problems/article-views-i/
-- tags: filtering, distinct, self-views
select distinct
    author_id as id
from
    views
where
    author_id = viewer_id
order by
    author_id asc