# Write your MySQL query state
select email as EMAIL
from person
group by email
having count(email)>1