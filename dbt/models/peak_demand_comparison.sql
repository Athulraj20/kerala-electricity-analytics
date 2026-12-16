{{ config(schema='gold') }}

select
    month,
    year(month) as calendar_year,
    month(month) as calendar_month,
    peak_demand_met_mw
from {{ ref('monthly_peak_demand') }}
where year(month) between 2024 and 2026
  and month(month) between 1 and 11
  and not partial_month
