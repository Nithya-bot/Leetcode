https://leetcode.com/problems/second-highest-salary/description/

select Max(salary) as SecondHighestSalary from Employee
where salary < (Select Max(salary) from Employee);
