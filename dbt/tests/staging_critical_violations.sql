select *
from {{ ref('staging') }}
where lpep_pickup_datetime is null
   or lpep_dropoff_datetime is null
   or lpep_dropoff_datetime <= lpep_pickup_datetime
   or lpep_pickup_datetime < timestamp '{{ var("period_start") }}'
   or lpep_pickup_datetime >= timestamp '{{ var("period_end") }}'
