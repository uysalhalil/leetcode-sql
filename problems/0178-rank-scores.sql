-- problem: 0178 rank scores
-- difficulty: medium
-- studysets: database-quest
-- url: https://leetcode.com/problems/rank-scores/
-- tags: window-functions, ranking, ordering
select
    score,
    rnk as rank
from
    (
        select
            score,
            dense_rank() over (
                order by
                    score desc
            ) as rnk
        from
            Scores
    ) as Ranked