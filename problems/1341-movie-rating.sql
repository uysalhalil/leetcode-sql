-- problem: 1341 movie rating 
-- difficulty: medium
-- studysets: top-sql-50, database-quest
-- url: https://leetcode.com/problems/movie-rating/
-- tags: window-functions, grouping, ordering, filtering
select
    us.name as results
from
    (
        select
            mr.user_id,
            u.name,
            count(mr.user_id) as cnt,
            rank() over (
                order by
                    count(mr.user_id) desc,
                    u.name asc
            ) as rnk
        from
            MovieRating as mr
            join Users as u on u.user_id = mr.user_id
        group by
            mr.user_id,
            u.name
    ) as us
where
    rnk = 1
union all
select
    mo.title as results
from
    (
        select
            mr.movie_id,
            m.title,
            avg(mr.rating::numeric) as avg_rating,
            rank() over (
                order by
                    avg(mr.rating::numeric) desc,
                    m.title asc
            ) as rnk
        from
            MovieRating as mr
            join Movies as m on m.movie_id = mr.movie_id
        where
            mr.created_at >= '2020-02-01'
            and mr.created_at < '2020-03-01'
        group by
            mr.movie_id,
            m.title
    ) as mo
where
    rnk = 1