select
    s.lpep_pickup_datetime as pickup_at,
    s.lpep_dropoff_datetime as dropoff_at,
    s.PULocationID as pickup_zone_id,
    pz.Zone as pickup_zone_name,
    pz.Borough as pickup_borough,
    s.DOLocationID as dropoff_zone_id,
    dz.Zone as dropoff_zone_name,
    dz.Borough as dropoff_borough,
    cast(s.lpep_pickup_datetime as date) as pickup_date,
    extract(hour from s.lpep_pickup_datetime) as pickup_hour,
    extract(isodow from s.lpep_pickup_datetime) as pickup_isodow,
    date_diff('second', s.lpep_pickup_datetime, s.lpep_dropoff_datetime)
        / 60.0 as duration_minutes,
    s.trip_distance,
    s.total_amount,
    s.quality_negative_total_amount_is_correction_violated as negative_total_flag
from {{ ref('staging') }} as s
left join {{ ref('taxi_zones') }} as pz on s.PULocationID = pz.LocationID
left join {{ ref('taxi_zones') }} as dz on s.DOLocationID = dz.LocationID
