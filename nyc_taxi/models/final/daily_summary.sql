{{ config(materialized='view') }}

with t as (
  select *
  from {{ ref('clean_trips') }}
)

select
  to_date(pickup_ts)                            as pickup_date,
  count(*)                                      as trip_count,
  avg(trip_distance)                            as avg_distance_miles,
  sum(total_amount)                             as total_revenue
from t
group by 1
