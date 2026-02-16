-- problem: 0550 game play analysis iv
-- difficulty: medium
-- studysets: top-sql-50
-- url: https://leetcode.com/problems/game-play-analysis-iv/
-- tags: aggregation, date-arithmetic, left-join
select
    round(
        avg(
            case
                when a2.event_date is null then 0
                else 1
            end
        ),
        2
    ) as fraction
from
    (
        select
            player_id,
            min(event_date) + 1 as first_login_plus_one
        from
            Activity
        group by
            player_id
    ) as a1
    left join Activity as a2 on a1.player_id = a2.player_id
    and a1.first_login_plus_one = a2.event_date