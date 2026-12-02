with top_three_highest_salary as (select d.name as Department,
e.name as Employee,
e.salary as Salary,
dense_rank() over(partition by e.departmentId order by e.salary desc) as top_three from Employee e
join Department d on e.departmentId=d.id) 
select Department,
Employee,
Salary from top_three_highest_salary where top_three<=3;