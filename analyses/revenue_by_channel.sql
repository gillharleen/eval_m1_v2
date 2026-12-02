-- Which channel brings more revenue: website or marketplace?
select
    source_system              as channel,
    count(distinct order_key)  as orders,
    sum(line_amount)           as revenue
from {{ ref('fct_orders') }}
where status <> 'cancelled'
group by source_system
order by revenue desc
