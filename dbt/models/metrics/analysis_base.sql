{{ config(materialized='ephemeral') }}

select *
from {{ ref('trips') }}
where pickup_at >= timestamp '{{ var("period_start") }}'
  and pickup_at < timestamp '{{ var("period_end") }}'
