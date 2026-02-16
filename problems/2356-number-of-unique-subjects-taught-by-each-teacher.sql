-- problem: 2356 number of unique subjects taught by each teacher
-- difficulty: easy
-- studysets: top-sql-50
-- url: https://leetcode.com/problems/number-of-unique-subjects-taught-by-each-teacher/
-- tags: aggregation, distinct
select
    teacher_id,
    count(distinct (subject_id)) as cnt
from
    Teacher
group by
    teacher_id