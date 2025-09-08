with source as (

    select *
    from {{ source('nyc_taxi_source', 'nyc_taxi') }}

),

cleaned as (

    select
        cast(vendor_id as varchar) as vendor_id,
        cast(passenger_count as int) as passenger_count,
        cast(trip_distance as double) as trip_distance,
        cast(rate_code_id as varchar) as rate_code_id,
        cast(payment_type as varchar) as payment_type,
        cast(fare_amount as double) as fare_amount,
        cast(tip_amount as double) as tip_amount,
        cast(total_amount as double) as total_amount,
        cast(year as int) as year,
        cast(month as int) as month
    from source
    where total_amount > 0
)

select * from cleaned