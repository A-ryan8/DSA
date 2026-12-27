# Write your MySQL query statement below
select id 
from(
select id,temperature,recordDate,
lag(temperature) over(order by recordDate) as c,
lag(recordDate) over()as prevr
from Weather)t where temperature>c and datediff(recordDate,prevr)=1