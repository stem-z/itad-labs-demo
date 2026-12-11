select
    count(*) as records_count,
    count(total_amount) filter (where total_amount >= 0) as cost_count,
    median(duration_minutes) as median_minutes,
    avg(total_amount) filter (where total_amount >= 0) as avg_amount
from {{ ref('analysis_base') }}
