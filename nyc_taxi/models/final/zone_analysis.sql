{{ config(materialized='view') }}

with t as (
  select *
  from {{ ref('clean_trips') }}
)

select
  pu_location_id                                as pu_location_id,
  count(*)                                      as trip_count,
  avg(total_amount)                             as avg_revenue,
  sum(total_amount)                             as total_revenue,
  avg(trip_distance)                            as avg_distance_miles
from t
group by 1
