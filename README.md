# Kerala Electricity Analytics

An eight-page Power BI project exploring Kerala’s electricity demand, supply, purchases, bids, consumer collections, and financial accounts.

![Kerala Electricity dashboard preview](media/KSEB-home-hydro-wind.png)

## Data pipeline

Airflow orchestrates the workflow, Databricks runs the data processing, and dbt builds and checks the reporting tables. Power BI presents the results through KPI cards, charts, and custom visuals with tooltips and load animations.

![Pipeline overview](media/kseb-pipeline-flow.png)

## Report pages

| Page | What it covers |
| --- | --- |
| Home | Project introduction and page navigation |
| Executive Overview | Key grid indicators and monthly comparisons |
| Demand | Monthly peak demand, annual peaks, and highest-demand months |
| Supply | Installed capacity, electricity imports, supply trends, and shortages |
| Purchases | Approved procurement costs and gross-to-net purchased energy |
| Bids | Quoted rates, offered capacity, and delivery windows |
| Revenue | Kerala electricity collections by consumer category |
| Accounts | Annual expenses, operating revenue, and reported profit or loss |

## Data definitions

- Monthly grid comparisons show complete months. December 2026 is identified as partial in the demand grid.
- Bid rates are supplier offers. Procurement costs on the Purchases page come from the regulatory settlement.
- Collections, operating revenue, and net profit or loss retain their respective source definitions.
- Financial figures reported by secondary sources are identified on the Accounts page.

## Sources

- Monthly grid data from NLDC via the Energy Project
- Kerala State Planning Board, Economic Review 2025
- Kerala State Electricity Regulatory Commission tender and truing-up orders
- Kerala Finance fiscal status report and labeled secondary reporting for FY 2025–26

## Findings

- Kerala consumer collections reached ₹20,565.20 crore in FY 2024–25. Domestic LT contributed ₹7,916.84 crore, or 38.5%.
- The FY 2024–25 regulatory settlement recorded ₹12,917.93 crore in approved purchase cost and 23,837.84 MU in net purchases.
- The FY 2025–26 tender extract contains 12 bids from three suppliers, quoting ₹4.39 to ₹9.20 per kWh.

## Run or explore the project

1. Upload the JSON inputs under `data/raw/` into the Unity Catalog volume `kseb_bronze.kseb_schema.kseb`. Update the model paths if using a different volume.
2. Copy `dbt/profiles.example.yml` to `dbt/profiles.yml`, set the Databricks environment variables locally, and install `dbt-databricks`. From `dbt/`, run `dbt run-operation load_peak_demand_bronze --profiles-dir .` and `dbt build --profiles-dir .`.
3. With Airflow 3 and its standard provider installed, expose `dbt/dags/` as the DAG folder while preserving its location relative to the dbt project. Give the worker access to dbt and trigger `kseb_peak_demand`.
4. Import `notebooks/inspect_grid.py` as a Databricks source notebook. Set its grid_table widget to the fully qualified dbt output table if it differs from the default.
5. Open the chart PDF in `dashboard/`. See [sources and dictionary](docs/data.md) and [how to capture run evidence](docs/run-evidence.md).
