{{ config(
    materialized='incremental',
    unique_key='ride_id',
    incremental_strategy='merge',
    on_schema_change='fail'
) }}

with rides as (
    select *
    from {{ ref('stg_bike') }} b
    {% if is_incremental() %}
    where b.started_at >= (
        select coalesce(
            dateadd(day, -{{ var('trip_lookback_days', 3) | int }}, max(t.start_time)),
            '0001-01-01'::timestamp
        )
        from {{ this }} t
    )
    {% endif %}
)
select
    b.ride_id,
    b.start_station_id,
    b.end_station_id,
    b.member_casual,
    b.started_at as start_time,
    b.ended_at as end_time,
    date(b.started_at) as trip_date,
    timestampdiff(second, b.started_at, b.ended_at) as trip_duration_seconds,
    hour(b.started_at) as hour_started_at,
    d.day_type,
    d.season_of_year,
    r.rider_label
from rides b
left join {{ ref('date_dimension') }} d on date(b.started_at) = d.date_started_at
left join {{ ref('rider_types') }} r on b.member_casual = r.member_casual
