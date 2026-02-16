-- problem: 0196 delete duplicate emails 
-- difficulty: easy
-- studysets: top-sql-50
-- url: https://leetcode.com/problems/delete-duplicate-emails/
-- tags: delete, filtering, grouping, subquery
delete from Person
where
    id not in (
        select
            min(id)
        from
            Person
        group by
            email
    )