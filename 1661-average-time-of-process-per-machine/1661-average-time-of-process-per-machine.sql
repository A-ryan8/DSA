# Write your MySQL query statement below
select machine_id,round(avg(t_p),3) as processing_time  from(
select *,timestamp-lag(timestamp) over(partition by machine_id,process_id ORDER BY timestamp) as t_p,lag(process_id) over() as p_i,lag(machine_id) over()as m_i
from Activity)t
where machine_id=m_i and process_id=p_i 
group by machine_id