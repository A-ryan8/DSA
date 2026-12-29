# Write your MySQL query statement below
select p.product_id,product_name
from Sales
left join Product as p
on Sales.product_id =p.product_id
group by product_id,product_name
having min(sale_date)>= '2019-01-01' and max(sale_date)<= '2019-03-31'