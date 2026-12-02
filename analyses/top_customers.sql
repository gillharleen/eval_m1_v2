-- Who are our best customers, and do they buy on both channels?
select
    c.full_name,
    c.city,
    count(distinct f.order_key)      as orders,
    count(distinct f.source_system)  as channels_used,
    sum(f.line_amount)               as total_spent
from {{ ref('fct_orders') }} f
join {{ ref('dim_customers') }} c
    on c.customer_key = f.customer_key
where f.status <> 'cancelled'
group by c.full_name, c.city
order by total_spent desc
