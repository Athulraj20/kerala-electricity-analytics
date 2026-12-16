select
    to_date(concat(month, '-01'), 'yyyy-MM-dd') as month,
    cast(value as bigint) as peak_demand_met_mw,
    cast(partial as boolean) as partial_month
from {{ source('bronze', 'monthly_peak_demand_raw') }}
