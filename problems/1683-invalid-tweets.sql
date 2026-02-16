-- problem: 1683 invalid tweets
-- difficulty: easy
-- studysets: top-sql-50
-- url: https://leetcode.com/problems/invalid-tweets/
-- tags: filtering, string-length
select
    tweet_id
from
    tweets
where
    length (content) > 15