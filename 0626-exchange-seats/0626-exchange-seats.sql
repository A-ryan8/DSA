# Write your MySQL query statement below
select id,coalesce((case when id%2=1 then l2 else l1 end),student) as student
from(
select *,lag(student) over(order by id) as l1,lead(student) over() as l2
from seat)t

