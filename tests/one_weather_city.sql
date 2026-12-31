select count(distinct city) as cities
from {{ ref('stg_weather') }}
{% if var('weather_city', '') %}
where city = '{{ var("weather_city") | replace("'", "''") }}'
{% endif %}
having count(distinct city) <> 1 or count(nullif(city, '')) <> count(*)
