-- problem: 1581 customer who visited but did not make any transactions
-- difficulty: easy
-- studysets: top-sql-50
-- url: https://leetcode.com/problems/customer-who-visited-but-did-not-make-any-transactions/
-- tags: left-join, filtering, aggregation
select
    v.customer_id,
    count(t.transaction_id) as count_no_trans
from
    visits v
    left join transactions t on v.visit_id = t.visit_id
where
    t.transaction_id is null
group by
    v.customer_id;