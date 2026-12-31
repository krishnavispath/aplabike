select ride_id
from {{ ref('stg_bike') }}
group by ride_id
having ride_id is null or count(*) > 1 or count(started_at) = 0
