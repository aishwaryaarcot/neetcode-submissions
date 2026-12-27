-- Write your query below

select distinct sp.name 
from sales_person sp
left join orders o
on sp.sales_id = o.sales_id
where sp.sales_id not in (
    select o.sales_id 
    from orders o
    left join company c 
    on c.com_id = o.com_id
    where c.name = 'CRIMSON'
);