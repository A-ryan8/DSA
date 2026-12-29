# Write your MySQL query statement below
select max(num) as num
from(
select num,count(*) as c
from MyNumbers
group by num
order by num desc)t where c=1 
