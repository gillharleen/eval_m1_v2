with all_orders as (
    select order_id, customer_id, order_date, status, updated_at, source_system
    from {{ ref('bronze_web_orders') }}
    union all
    select order_id, customer_id, order_date, status, updated_at, source_system
    from {{ ref('bronze_mkt_orders') }}
)

select
    {{ make_key('source_system', 'order_id') }} as order_key,
    {{ make_key('source_system', 'customer_id') }} as source_customer_key,
    source_system,
    order_date,
    {{ clean_text('status') }} as status,
    updated_at
from all_orders
