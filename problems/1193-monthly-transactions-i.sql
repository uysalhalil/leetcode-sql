-- problem: 1193 monthly transactions i
-- difficulty: medium
-- studysets: top-sql-50, database-quest
-- url: https://leetcode.com/problems/monthly-transactions-i/
-- tags: aggregation, conditional-logic, date-formatting
select
    to_char(trans_date, 'YYYY-MM') as month,
    country,
    count(*) as trans_count,
    sum(
        case
            when state = 'approved' then 1
            else 0
        end
    ) as approved_count,
    sum(amount) as trans_total_amount,
    sum(
        case
            when state = 'approved' then amount
            else 0
        end
    ) as approved_total_amount
from
    Transactions
group by
    to_char(trans_date, 'YYYY-MM'),
    country