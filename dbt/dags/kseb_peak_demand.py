from datetime import timedelta
from pathlib import Path

from airflow.providers.standard.operators.bash import BashOperator
from airflow.sdk import DAG

PROJECT = str(Path(__file__).resolve().parents[1])
DBT = 'dbt --no-use-colors'

with DAG("kseb_peak_demand", schedule=None, catchup=False):
    load_bronze = BashOperator(
        task_id="load_bronze",
        cwd=PROJECT,
        bash_command=f"{DBT} run-operation load_peak_demand_bronze --profiles-dir .",
        retries=1,
        retry_delay=timedelta(minutes=1),
    )
    build_models = BashOperator(
        task_id="build_silver_and_gold",
        cwd=PROJECT,
        bash_command=f"{DBT} build --profiles-dir .",
    )
    load_bronze >> build_models
