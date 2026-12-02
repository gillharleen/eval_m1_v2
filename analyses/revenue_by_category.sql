-- Which product category earns the most?
select
    p.category,
    count(distinct f.order_key)  as orders,
    sum(f.quantity)              as units_sold,
    sum(f.line_amount)           as revenue
from {{ ref('fct_orders') }} f
join {{ ref('dim_products') }} p
    on p.product_id = f.product_id
where f.status <> 'cancelled'
group by p.category
order by revenue desc
