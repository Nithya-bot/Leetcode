https://leetcode.com/problems/customer-who-visited-but-did-not-make-any-transactions/description/

select v.customer_id, count(v.customer_id) as count_no_trans from Visits v
left join Transactions t 
on v.visit_id = t.visit_id
where t.transaction_id is null
group by v.customer_id;


correlated subquery equivalent

  Pattern - NOT EXISTS + matching outer and inner table IDs + GROUP BY.

select v.customer_id, count(v.customer_id) as count_no_trans from Visits v
where not exists(
    select * from Transactions t
    where v.visit_id = t.visit_id
    )
    group by v.customer_id;
