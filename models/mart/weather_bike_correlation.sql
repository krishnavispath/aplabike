{{ config(materialized='table') }}

select t.*, w.daily_weather_date, w.dominant_weather, w.avg_temp,
       w.avg_pressure, w.avg_humidity, w.avg_clouds
from {{ ref('trip_fact') }} t
left join {{ ref('dominant_weather') }} w on t.trip_date = w.daily_weather_date
