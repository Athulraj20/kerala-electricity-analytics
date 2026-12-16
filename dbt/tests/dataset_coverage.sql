select 'grid_monthly' as dataset from {{ ref('grid_monthly') }} having count(*) <> 48 or count(distinct month) <> 48
union all
select 'purchase_settlement' as dataset from {{ ref('purchase_settlement') }} having count(*) <> 20
union all
select 'tender_offers' as dataset from {{ ref('tender_offers') }} having count(*) <> 12 or count(offer_month) <> 12
union all
select 'revenue_collections' as dataset from {{ ref('revenue_collections') }} having count(*) <> 9
union all
select 'annual_accounts' as dataset from {{ ref('annual_accounts') }} having count(*) <> 2
union all
select 'kerala_revenue_total' as dataset from {{ ref('kerala_revenue_total') }} having count(*) <> 1
union all
select 'published_monthly_shortage' as dataset from {{ ref('published_monthly_shortage') }} having count(*) <> 13
