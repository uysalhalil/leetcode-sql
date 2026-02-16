-- problem: 1517 find users with valid e-mails 
-- difficulty: easy 
-- studysets: top-sql-50 
-- url: https://leetcode.com/problems/find-users-with-valid-e-mails/ 
-- tags: regex, filtering, string-matching
select
    user_id,
    name,
    mail
from
    Users
where
    mail ~ ('^[a-zA-Z][a-zA-Z0-9._-]*@leetcode\.com$')