# Write your MySQL query statement below
select contest_id,round(c*100/(select count(*) from Users),2) as percentage 
from(
select contest_id,count(*) as c
from Register as r
group by contest_id)t
order by percentage desc, contest_id 