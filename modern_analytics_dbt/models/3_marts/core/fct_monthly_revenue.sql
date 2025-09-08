with trips as (
    select * from {{ ref('stg_nyc_taxi') }}
),

aggregated as (
    select
        year,
        month,
        count(*) as total_trips,
        sum(total_amount) as total_revenue,
        avg(trip_distance) as avg_trip_distance,
        avg(fare_amount) as avg_fare,
        sum(tip_amount) as total_tips,
        count(distinct payment_type) as payment_methods_used
    from trips
    group by year, month
)

select * from aggregated