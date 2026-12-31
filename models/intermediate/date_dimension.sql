with dates as (
    select distinct date(started_at) as date_started_at
    from {{ ref('stg_bike') }}
    where started_at is not null
)
select
    d.date_started_at,
    case when dayofweekiso(d.date_started_at) >= 6 then 'WEEKEND'
         else 'BUSINESSDAY' end as day_type,
    s.season_of_year
from dates d
left join {{ ref('month_seasons') }} s
    on month(d.date_started_at) = s.month_num
