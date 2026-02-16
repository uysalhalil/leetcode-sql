-- problem: 0602 friend requests ii who has the most friends
-- difficulty: medium
-- studysets: top-sql-50
-- url: https://leetcode.com/problems/friend-requests-ii-who-has-the-most-friends/
-- tags: aggregation, union-all, grouping, ordering
select
    user_id as id,
    sum(friend_count) as num
from
    (
        select
            requester_id as user_id,
            count(requester_id) as friend_count
        from
            RequestAccepted
        group by
            requester_id
        union all
        select
            accepter_id as user_id,
            count(accepter_id) as friend_count
        from
            RequestAccepted
        group by
            accepter_id
    )
group by
    user_id
order by
    num desc
limit
    1