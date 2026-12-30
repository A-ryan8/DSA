# Write your MySQL query statement below
select ea.name
from Employee as e
left join Employee as ea
on e.managerId=ea.id
group by e.managerId
having count(ea.id)>=5
