select *, 'web' as source_system
from {{ source('web_app', 'customers') }}
