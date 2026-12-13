# Write your MySQL query statement below
 
select person_name 
from (
select person_name,SUM(weight) over (order by turn) AS total_weight
from queue
) as q

WHERE total_weight <= 1000
order by total_weight desc
limit 1
 


