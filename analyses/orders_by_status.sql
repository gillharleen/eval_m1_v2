-- How many orders, items and how much value per status?
select
    status,
    count(distinct order_key)  as orders,
    count(*)                   as order_items,
    sum(line_amount)           as order_value
from {{ ref('fct_orders') }}
group by status
order by orders desc
