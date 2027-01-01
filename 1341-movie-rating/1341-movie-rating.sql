# Write your MySQL query statement below
(select name as results
from users
left join movierating
on users.user_id=movierating.user_id
group by users.user_id

order by count(*) desc, name
limit 1)

union all

(select title as results
from movies as m
left join movierating as mv
on m.movie_id=mv.movie_id
where date_format(created_at,'%Y-%m')='2020-02'
group by m.movie_id
order by avg(rating) desc, title 
limit 1)
