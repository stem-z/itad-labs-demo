select *
from {{ ref('taxi_zones') }}
where nullif(trim(Zone), '') is null or nullif(trim(Borough), '') is null
