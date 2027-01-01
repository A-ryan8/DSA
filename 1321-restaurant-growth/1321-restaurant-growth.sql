select visited_on,sum(amount) over(rows between 6 preceding and current row) as amount,round(avg(amount) over(rows between 6 preceding and current row),2) as average_amount
from(
select visited_on ,sum(amount) as amount
from customer
group by visited_on
order by visited_on)t
LIMIT 18446744073709551615 OFFSET 6;

