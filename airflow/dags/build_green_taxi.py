from datetime import datetime

from airflow import DAG
from airflow.operators.bash import BashOperator
from airflow.sensors.external_task import ExternalTaskSensor

with DAG(
    dag_id="build_green_taxi",
    description="Обновляет staging, карантин, витрину и метрики.",
    start_date=datetime(2026, 9, 30),
    end_date=datetime(2026, 9, 30),
    schedule="@daily",
    catchup=True,
    tags=["dbt", "green-taxi"],
    max_active_runs=1,
    params={
        "period_start": "2025-01-01",
        "period_end": "2025-02-01",
    },
) as dag:
    wait_for_trips = ExternalTaskSensor(
        task_id="wait_for_trips",
        external_dag_id="ingest_raw",
        failed_states=["failed"],
        mode="reschedule",
        poke_interval=5,
        timeout=600,
    )
    wait_for_zones = ExternalTaskSensor(
        task_id="wait_for_zones",
        external_dag_id="ingest_taxi_zone_lookup",
        mode="reschedule",
        poke_interval=5,
        timeout=600,
    )

    build = BashOperator(
        task_id="dbt_build",
        cwd="/opt/airflow/project/dbt",
        bash_command=(
            "dbt build --vars '{"
            '"source_ingested_on": "{{ ds }}", '
            '"period_start": "{{ params.period_start }}", '
            '"period_end": "{{ params.period_end }}"'
            "}'"
        ),
    )

    [wait_for_trips, wait_for_zones] >> build
