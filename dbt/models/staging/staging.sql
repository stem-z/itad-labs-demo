select
    * exclude (missing_time, bad_duration, outside_period, negative_amount),
    negative_amount as quality_negative_total_amount_is_correction_violated
from {{ ref('checked_trips') }}
where not (missing_time or bad_duration or outside_period)
