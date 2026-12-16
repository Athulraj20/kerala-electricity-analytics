select calendar_year
from {{ ref('peak_demand_comparison') }}
group by calendar_year
having count(*) <> 11 or count(distinct calendar_month) <> 11

union all

select 0 as calendar_year
from {{ ref('peak_demand_comparison') }}
having count(*) <> 33
