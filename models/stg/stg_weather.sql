with daily_weather as(
    select
    date(time) as daily_weather,
    trim(cityname) as city,
    nullif(trim(weather), '') as weather,
    temp,
    pressure,
    humidity,
    clouds

    from {{ source('my_source', 'weather_data') }}
)

select * from daily_weather