https://leetcode.com/problems/tree-node/description/

select id,
case
    when p_id is null then 'Root'
    when id in (Select p_id from Tree) then 'Inner'
    else 'Leaf'
end as type
from Tree;
