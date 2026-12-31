select count(distinct month_num) as months
from {{ ref('month_seasons') }}
having count(distinct month_num) <> 12
    or min(month_num) <> 1 or max(month_num) <> 12
    or count_if(month_num <> floor(month_num)) > 0
