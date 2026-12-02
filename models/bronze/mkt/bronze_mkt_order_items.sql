select *, 'mkt' as source_system
from {{ ref('mkt_order_items') }}
