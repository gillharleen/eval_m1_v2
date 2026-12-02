{{ config(
    materialized='incremental',
    unique_key='order_item_key',
    incremental_strategy='delete+insert'
) }}

select
    i.order_item_key,
    o.order_key,
    o.source_system,
    c.customer_key,
    i.product_id,
    o.order_date,
    o.status,
    i.quantity,
    i.unit_price,
    i.quantity * i.unit_price as line_amount,
    o.updated_at,
    current_timestamp as dbt_loaded_at
from {{ ref('silver_order_items') }} i
join {{ ref('silver_orders') }} o
    on o.order_key = i.order_key
join {{ ref('silver_customers') }} c
    on c.source_customer_key = o.source_customer_key

{% if is_incremental() %}
    {% if var('backfill_start', none) is not none %}
where o.order_date >= '{{ var('backfill_start') }}'
  and o.order_date <= '{{ var('backfill_end') }}'
    {% else %}
where o.updated_at > (select max(updated_at) from {{ this }})
    {% endif %}
{% endif %}
