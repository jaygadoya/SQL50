# Write your MySQL query statement below
with dups as (
    select email, row_number() over(partition by email order by id) as rnk
    from Person
)
select email as Email
from dups
where rnk = 2