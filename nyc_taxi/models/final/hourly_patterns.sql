{{ config(materialized='view') }}

with t as (
  select *
  from {{ ref('clean_trips') }}
)

select
  pickup_hour                                   as hour_of_day,
  count(*)                                      as trip_count,
  avg(total_amount)                             as avg_revenue,
  sum(total_amount)                             as total_revenue,
  avg(avg_speed_mph)                            as avg_speed_mph
from t
group by 1
order by 1
