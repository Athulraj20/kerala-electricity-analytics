select total.kerala_only_crore
from {{ ref('kerala_revenue_total') }} as total
cross join (
    select sum(cast(revenue_crore as decimal(18,2))) as collected
    from {{ ref('revenue_collections') }}
    where market = 'Kerala'
) as detail
where abs(total.kerala_only_crore - detail.collected) > 0.05
