# Write your MySQL query statement below
select player_id,event_date as first_login
from(
    select player_id,event_date,
coalesce(lag(player_id) over(order by player_id,event_date),0) as e
from Activity)t where player_id!=e