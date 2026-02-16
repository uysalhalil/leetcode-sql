-- problem: 0608 tree node 
-- difficulty: medium 
-- studysets: database-quest 
-- url: https://leetcode.com/problems/tree-node/ 
-- tags: case, subquery, classification, hierarchy
select
    id,
    case
        when p_id is null then 'Root'
        when id in (
            select
                p_id
            from
                Tree
        ) then 'Inner'
        else 'Leaf'
    end as
type
from
    Tree