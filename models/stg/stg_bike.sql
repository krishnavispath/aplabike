with bike as(
    select
    ride_id,
    to_timestamp(started_at) as started_at,
    to_timestamp(ended_at) as ended_at,
    start_station_name,
    start_station_id,
    end_station_name,
    end_station_id,
    start_lat,
    start_lng,
    end_lat,
    end_lng,
    lower(trim(member_casual)) as member_casual
    from {{ source('my_source', 'bike_rides') }}
)

select * from bike