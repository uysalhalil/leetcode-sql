-- problem: 0262 trips and users 
-- difficulty: hard 
-- studysets: database-quest 
-- url: https://leetcode.com/problems/trips-and-users/ 
-- tags: joins, filtering, conditional-aggregation, date-range
select
    request_at as Day,
    round(
        sum(
            case
                when status = 'completed' then 0
                else 1
            end
        )::numeric / count(status),
        2
    ) as "Cancellation Rate"
from
    Trips as t
where
    t.client_id in (
        select
            users_id
        from
            Users
        where
            banned = 'No'
    )
    and t.driver_id in (
        select
            users_id
        from
            Users
        where
            banned = 'No'
    )
    and t.request_at between '2013-10-01' and '2013-10-03'
group by
    request_at