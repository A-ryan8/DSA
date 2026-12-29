# Write your MySQL query statement below
select class
from(
select class,
    count(*) as c
from courses
group by class)t where c>=5