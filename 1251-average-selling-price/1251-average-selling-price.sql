# Write your MySQL query statement below
select u.product_id,round(coalesce(sum(units*price)/sum(units),0),2)as average_price
from prices as u
left join UnitsSold as p
on u.product_id=p.product_id
and purchase_date>=start_date and purchase_date<=end_date
group by u.product_id