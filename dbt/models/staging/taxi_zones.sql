select LocationID, Zone, Borough
from {{ source('raw', 'taxi_zone_lookup') }}
