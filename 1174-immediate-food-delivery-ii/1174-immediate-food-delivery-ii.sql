# Write your MySQL query statement below
select  sum(case when order_date = customer_pref_delivery_date then 1 else 0 end)/sum(case when order_date=fs then 1 else 0 end) *100 as immediate_percentage  from(
select * ,first_value(order_date) over(partition by customer_id order by order_date) as fs
from delivery)t
where  order_date=fs