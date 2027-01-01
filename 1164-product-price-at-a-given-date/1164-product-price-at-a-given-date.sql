# Write your MySQL query statement below

select s.product_id,COALESCE(c.price, 10) AS price
from
(select distinct  product_id 
from products) as s
left join(

select product_id,new_price as price
from(
select *,row_number() over(partition by product_id order by change_date desc) as r
from products
where change_date<= '2019-08-16')t
where r=1) as c
on s.product_id=c.product_id



