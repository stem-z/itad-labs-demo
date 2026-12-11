{{ config(materialized='ephemeral') }}

select
    *,
    lpep_pickup_datetime is null or lpep_dropoff_datetime is null as missing_time,
    coalesce(lpep_dropoff_datetime <= lpep_pickup_datetime, false) as bad_duration,
    coalesce(
        lpep_pickup_datetime < timestamp '{{ var("period_start") }}'
        or lpep_pickup_datetime >= timestamp '{{ var("period_end") }}',
        false
    ) as outside_period,
    coalesce(total_amount < 0, false) as negative_amount
from {{ source('raw', 'green_tripdata') }}
