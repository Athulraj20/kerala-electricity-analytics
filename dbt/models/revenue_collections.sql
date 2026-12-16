select 2024 as fiscal_year_start, revenue_collected_2024_25.source as source_url, row.*
from read_files('/Volumes/kseb_bronze/kseb_schema/kseb/kseb-purchases-and-revenue.json', format => 'json', multiLine => true)
lateral view explode(revenue_collected_2024_25.rows) records as row
