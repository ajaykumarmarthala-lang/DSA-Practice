with result as(
    select person_name ,turn, sum(weight) over(order by turn) as running_weight from Queue
)select person_name from result where running_weight<=1000 order by turn desc limit 1;