with base as (
    select *
    from {{ ref('stg_yellow_taxi_trips') }}
),

filtered as (
    select *
    from base
    where 1=1
      -- montants négatifs
      and fare_amount >= 0
      and total_amount >= 0

      -- pickup < dropoff
      and pickup_ts < dropoff_ts

      -- distance entre 0.1 et 100
      and trip_distance between 0.1 and 100

      -- zones non nulles
      and pu_location_id is not null
      and do_location_id is not null
),

enriched as (
    select
        -- colonnes d'origine utiles
        vendor_id,
        pickup_ts,
        dropoff_ts,
        passenger_count,
        trip_distance,
        ratecode_id,
        store_and_fwd_flag,
        pu_location_id,
        do_location_id,
        payment_type,

        fare_amount,
        extra,
        mta_tax,
        tip_amount,
        tolls_amount,
        improvement_surcharge,
        total_amount,
        congestion_surcharge,
        airport_fee,
        cbd_congestion_fee,

        -- durée en minutes
        datediff('minute', pickup_ts, dropoff_ts) as trip_duration_min,

        -- dimensions temporelles
        extract(hour  from pickup_ts) as pickup_hour,
        extract(day   from pickup_ts) as pickup_day,
        extract(month from pickup_ts) as pickup_month,

        -- vitesse moyenne (miles / heure)
        case
          when datediff('second', pickup_ts, dropoff_ts) > 0
            then trip_distance / (datediff('second', pickup_ts, dropoff_ts) / 3600.0)
          else null
        end as avg_speed_mph,

        -- % pourboire (sur fare_amount)
        case
          when fare_amount > 0 then tip_amount / fare_amount
          else null
        end as tip_pct

    from filtered
)

select * from enriched
