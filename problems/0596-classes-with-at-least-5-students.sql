-- problem: 0596 classes with at least 5 students
-- difficulty: easy
-- studysets: top-sql-50, database-quest
-- url: https://leetcode.com/problems/classes-with-at-least-5-students/
-- tags: aggregation, filtering
select
    class
from
    Courses
group by
    class
having
    count(class) > 4