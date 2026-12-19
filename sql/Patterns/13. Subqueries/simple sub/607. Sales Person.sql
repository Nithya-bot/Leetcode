https://leetcode.com/problems/sales-person/description/

Select s.name from SalesPerson s where s.sales_id not in
(Select o.sales_id from Company c inner join Orders o
on c.com_id = o.com_id
where c.name = 'RED');
