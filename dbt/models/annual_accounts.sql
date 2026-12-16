select cast(left(row.fy, 4) as int) as fiscal_year_start, row.*
from read_files('/Volumes/kseb_bronze/kseb_schema/kseb/kseb-purchases-and-revenue.json', format => 'json', multiLine => true)
lateral view explode(annual_accounts) records as row
