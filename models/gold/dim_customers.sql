with ranked as (
    select
        *,
        row_number() over (
            partition by customer_key
            order by updated_at desc
        ) as rn2
    from {{ ref('silver_customers') }}
)

select
    customer_key,
    full_name,
    email,
    city,
    created_at as customer_since
from ranked
where rn2 = 1
