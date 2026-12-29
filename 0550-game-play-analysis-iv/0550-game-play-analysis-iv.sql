# Write your MySQL query statement below
select round(sum(case when p_d=1 and player_id=p_p then 1 else 0 end)/sum(case when player_id!=p_p  then 1 else 0 end),2) as fraction from(
select *,datediff(event_date,first_value(event_date) over(partition by player_id order by player_id,event_date)) as p_d
,coalesce(lag(player_id) over() ,0)as p_p
from Activity)t
