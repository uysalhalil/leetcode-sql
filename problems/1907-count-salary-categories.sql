-- problem: 1907 count salary categories
-- difficulty: medium
-- studysets: top-sql-50
-- url: https://leetcode.com/problems/count-salary-categories/
-- tags: conditional-aggregation, unions, filtering
select
    'Low Salary' as category,
    count(*) as accounts_count
from
    Accounts
where
    income < 20000
union
select
    'Average Salary' as category,
    count(*) as accounts_count
from
    Accounts
where
    income between 20000 and 50000
union
select
    'High Salary' as category,
    count(*) as accounts_count
from
    Accounts
where
    income > 50000