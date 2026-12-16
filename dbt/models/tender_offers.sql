select 2025 as fiscal_year_start, tender_offers_2025_26.source as source_url, row.*, to_date(concat('20', right(row.month, 2), '-', case left(row.month, 3) when 'Sep' then '09' when 'Oct' then '10' when 'Nov' then '11' when 'Dec' then '12' when 'Mar' then '03' end, '-01')) as offer_month
from read_files('/Volumes/kseb_bronze/kseb_schema/kseb/kseb-purchases-and-revenue.json', format => 'json', multiLine => true)
lateral view explode(tender_offers_2025_26.rows) records as row
