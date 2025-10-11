{% snapshot scd_smartphone_prices %}

{{
    config(
      target_schema='snapshots',
      unique_key='sale_id',
      strategy='check',
      check_cols=['price_usd'],
    )
}}

-- Select the table you want to track
select sale_id, price_usd
from {{ ref('stg_smartphone_sales') }}

{% endsnapshot %}
