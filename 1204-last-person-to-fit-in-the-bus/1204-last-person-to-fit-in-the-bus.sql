# Write your MySQL query statement below
select person_name
from(
select person_name,sum(weight) over(order by turn) as c
from queue)t
where c<=1000
order by c desc
limit 1
