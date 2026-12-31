with observations as (
    select * from {{ ref('stg_weather') }}
    {% if var('weather_city', '') %}
    where city = '{{ var("weather_city") | replace("'", "''") }}'
    {% endif %}
),
daily as (
    select daily_weather as daily_weather_date,
           round(avg(temp), 2) as avg_temp,
           round(avg(pressure), 2) as avg_pressure,
           round(avg(humidity), 2) as avg_humidity,
           round(avg(clouds), 2) as avg_clouds
    from observations
    group by daily_weather
),
conditions as (
    select daily_weather, weather as dominant_weather
    from observations
    where weather is not null
    group by daily_weather, weather
    qualify row_number() over (
        partition by daily_weather order by count(*) desc, weather
    ) = 1
)
select d.daily_weather_date, c.dominant_weather,
       d.avg_temp, d.avg_pressure, d.avg_humidity, d.avg_clouds
from daily d
left join conditions c on d.daily_weather_date = c.daily_weather
