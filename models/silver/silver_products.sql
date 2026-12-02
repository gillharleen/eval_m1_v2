select product_id, trim(product_name) as product_name, category, price
from {{ ref('bronze_web_products') }}
where price > 0
