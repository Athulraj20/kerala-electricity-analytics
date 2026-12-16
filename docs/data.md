# Data dictionary

| Dataset | Grain | Main fields |
| --- | --- | --- |
| Monthly grid | One row per calendar month | month, peak_demand_met_mw (MW), average_daily_energy_met_gwh (GWh/day), load_factor_percent (%), own_supply_percent (%), shortage_mu (million kWh), partial_month (boolean) |
| Annual supply | One row per March year end | year, source capacities in MW, imports_mu (million kWh) |
| Purchase settlement | One line of the regulatory order | line, row_type, approved energy at Kerala periphery (MU), claimed and approved cost (₹ crore) |
| Tender offers | One offer line | delivery month, delivery hours, bidder, plant, MW, ₹/kWh |
| Collections | One consumer category or trading row | category, market, energy_mu, revenue_crore |
| Annual accounts extract | One fiscal year | fiscal year, power purchase expense, operating revenue where available (₹ crore) |

## Source links

- [Kerala Economic Review 2025, collections appendix](https://spb.kerala.gov.in/economic-review/ER2025/appendix/1122.html)
- [KSERC truing-up order](https://www.keraladspc.org/legal/KSERC_Truing_Up_Order_Pages_74_128.pdf#page=2)
- [KSERC tender order](https://dev.erckerala.org/api/storage/orders/GtLct3XERsdDhtZYy31WlrpuqmmHX6KzhgHmnCnC.pdf#page=6)
- [Kerala Finance fiscal status report](https://finance.kerala.gov.in/includeWeb/fileViewer.jsp?dId=d6we5vb8ya9zc7x#page=115)
- Monthly grid JSON inputs retain the NLDC series as supplied in the project.
