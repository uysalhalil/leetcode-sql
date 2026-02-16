-- problem: 1729 find followers count
-- difficulty: easy
-- studysets: top-sql-50
-- url: https://leetcode.com/problems/find-followers-count/
-- tags: aggregation, grouping, ordering
select
    user_id,
    count(follower_id) as followers_count
from
    Followers
group by
    user_id
order by
    user_id asc