select 2024 as fiscal_year_start, revenue_collected_2024_25.kerala_only_crore as kerala_only_crore,
       revenue_collected_2024_25.method as calculation_method, revenue_collected_2024_25.source as source_url
from read_files('/Volumes/kseb_bronze/kseb_schema/kseb/kseb-purchases-and-revenue.json', format => 'json', multiLine => true)
