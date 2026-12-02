with all_customers as (
    select customer_id, full_name, email, city, created_at, updated_at, source_system
    from {{ ref('bronze_web_customers') }}
    union all
    select customer_id, full_name, email, city, created_at, updated_at, source_system
    from {{ ref('bronze_mkt_customers') }}
),

cleaned as (
    select
        {{ make_key('source_system', 'customer_id') }} as source_customer_key,
        md5({{ clean_text('email') }}) as customer_key,
        source_system,
        customer_id,
        initcap(trim(full_name)) as full_name,
        {{ clean_text('email') }} as email,
        initcap(trim(city)) as city,
        created_at,
        updated_at,
        row_number() over (
            partition by source_system, customer_id
            order by updated_at desc
        ) as rn
    from all_customers
)

select * from cleaned
where rn = 1
