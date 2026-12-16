with average_daily_energy_met_gwh as (
    select to_date(concat(month, '-01')) as month, cast(value as double) as average_daily_energy_met_gwh
    from read_files('/Volumes/kseb_bronze/kseb_schema/kseb/average_daily_energy_met_gwh.json', format => 'json', multiLine => true)
),
 india_load_factor_percent as (
    select to_date(concat(month, '-01')) as month, cast(value as double) as india_load_factor_percent
    from read_files('/Volumes/kseb_bronze/kseb_schema/kseb/india_load_factor_percent.json', format => 'json', multiLine => true)
),
 load_factor_percent as (
    select to_date(concat(month, '-01')) as month, cast(value as double) as load_factor_percent
    from read_files('/Volumes/kseb_bronze/kseb_schema/kseb/load_factor_percent.json', format => 'json', multiLine => true)
),
 own_supply_percent as (
    select to_date(concat(month, '-01')) as month, cast(value as double) as own_supply_percent
    from read_files('/Volumes/kseb_bronze/kseb_schema/kseb/own_supply_percent.json', format => 'json', multiLine => true)
),
 scheduled_drawal_deviation_mu as (
    select to_date(concat(month, '-01')) as month, cast(value as double) as scheduled_drawal_deviation_mu
    from read_files('/Volumes/kseb_bronze/kseb_schema/kseb/scheduled_drawal_deviation.json', format => 'json', multiLine => true)
)
select peak.*, average_daily_energy_met_gwh, india_load_factor_percent, load_factor_percent, own_supply_percent, scheduled_drawal_deviation_mu
from {{ ref('monthly_peak_demand') }} as peak
join average_daily_energy_met_gwh using (month)
join india_load_factor_percent using (month)
join load_factor_percent using (month)
join own_supply_percent using (month)
join scheduled_drawal_deviation_mu using (month)
