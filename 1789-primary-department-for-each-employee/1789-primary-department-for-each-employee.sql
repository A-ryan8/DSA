# Write your MySQL query statement below
select employee_id,department_id from(
select *,count(*) over(partition by employee_id) as c
from employee)



t where c=1 or primary_flag="Y"