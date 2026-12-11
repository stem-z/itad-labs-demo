select
    * exclude (missing_time, bad_duration, outside_period, negative_amount),
    concat(
        case when missing_time then 'pickup_and_dropoff_present;' else '' end,
        case when bad_duration then 'positive_trip_duration;' else '' end,
        case when outside_period then 'pickup_in_january_2025;' else '' end
    ) as quality_rule_ids,
    concat(
        case when missing_time then 'Не заполнено время; ' else '' end,
        case when bad_duration then 'Неположительная длительность; ' else '' end,
        case when outside_period then 'Посадка вне января 2025; ' else '' end
    ) as quarantine_reason
from {{ ref('checked_trips') }}
where missing_time or bad_duration or outside_period
