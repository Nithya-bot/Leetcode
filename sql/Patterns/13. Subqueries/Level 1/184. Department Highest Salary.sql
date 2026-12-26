https://leetcode.com/problems/department-highest-salary/

select d.name as Department, e.name as Employee, e.salary as Salary
from Employee e inner join Department d
on e.departmentId = d.id
where e.salary = (Select max(salary) 
from Employee e1
where e.departmentId = e1.departmentId);
