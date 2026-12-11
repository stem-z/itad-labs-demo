with grouped as (
    select
        pickup_hour,
        count(*) as records_count,
        count(total_amount) filter (where total_amount >= 0) as cost_count,
        sum(total_amount) filter (where total_amount >= 0) as cost_sum,
        median(duration_minutes) as median_minutes,
        avg(total_amount) filter (where total_amount >= 0) as avg_amount
    from {{ ref('analysis_base') }}
    group by pickup_hour
)
select *,
    100.0 * records_count / nullif(sum(records_count) over (), 0) as percent_of_records
from grouped
