with all_items as (
    select order_item_id, order_id, product_id, quantity, unit_price, source_system
    from {{ ref('bronze_web_order_items') }}
    union all
    select order_item_id, order_id, product_id, quantity, unit_price, source_system
    from {{ ref('bronze_mkt_order_items') }}
)

select
    {{ make_key('source_system', 'order_item_id') }} as order_item_key,
    {{ make_key('source_system', 'order_id') }} as order_key,
    product_id,
    quantity,
    unit_price
from all_items
where quantity > 0
