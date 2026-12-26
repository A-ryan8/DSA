# Write your MySQL query statement below
select s.name
from Salesperson as s
where s.sales_id not in
    (select 
        o.sales_id
        from orders as o
        left join company as c
        on o.com_id=c.com_id
        where c.name='RED')