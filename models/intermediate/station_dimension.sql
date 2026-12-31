with observations as (
    select start_station_id as station_id, start_station_name as station_name,
           start_lat as station_lat, start_lng as station_lng, started_at as seen_at
    from {{ ref('stg_bike') }}
    union all
    select end_station_id, end_station_name, end_lat, end_lng, ended_at
    from {{ ref('stg_bike') }}
)
select station_id, station_name, station_lat, station_lng
from observations
where station_id is not null
qualify row_number() over (
    partition by station_id
    order by iff(station_name is not null and station_lat is not null
                 and station_lng is not null, 0, 1),
             seen_at desc nulls last, station_name nulls last,
             station_lat nulls last, station_lng nulls last
) = 1
