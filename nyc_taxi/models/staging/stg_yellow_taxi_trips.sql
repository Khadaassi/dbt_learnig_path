with src as (
    select *
    from {{ source('raw', 'YELLOW_TAXI_TRIPS') }}
),

typed as (
    select
        vendorid::number as vendor_id,

        to_timestamp_ntz(tpep_pickup_datetime / 1000000)  as pickup_ts,
        to_timestamp_ntz(tpep_dropoff_datetime / 1000000) as dropoff_ts,

        passenger_count::number as passenger_count,
        trip_distance::float    as trip_distance,

        ratecodeid::number as ratecode_id,
        store_and_fwd_flag::string as store_and_fwd_flag,

        pulocationid::number as pu_location_id,
        dolocationid::number as do_location_id,

        payment_type::number as payment_type,

        fare_amount::number(12,2)           as fare_amount,
        extra::number(12,2)                 as extra,
        mta_tax::number(12,2)               as mta_tax,
        tip_amount::number(12,2)            as tip_amount,
        tolls_amount::number(12,2)          as tolls_amount,
        improvement_surcharge::number(12,2) as improvement_surcharge,
        total_amount::number(12,2)          as total_amount,
        congestion_surcharge::number(12,2)  as congestion_surcharge,
        airport_fee::number(12,2)           as airport_fee,
        cbd_congestion_fee::number(12,2)    as cbd_congestion_fee
    from src
),

cleaned as (
    select *
    from typed
    where 1=1
      and pickup_ts is not null
      and dropoff_ts is not null
      and pu_location_id is not null
      and do_location_id is not null
      and dropoff_ts >= pickup_ts
      and trip_distance > 0
      and trip_distance <= 1000
      and fare_amount >= 0
      and total_amount >= 0
      and tip_amount >= 0
      and tolls_amount >= 0
      and extra >= 0
      and mta_tax >= 0
      and improvement_surcharge >= 0
      and congestion_surcharge >= 0
      and airport_fee >= 0
      and cbd_congestion_fee >= 0
)

select * from cleaned
