select ride_id from {{ ref('trip_fact') }}
where trip_duration_seconds is null or trip_duration_seconds <= 0
