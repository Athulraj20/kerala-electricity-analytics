# Databricks notebook source
# MAGIC %md
# MAGIC # Inspect Kerala electricity reporting data
# MAGIC Run the Airflow DAG or dbt build before opening this notebook.

# COMMAND ----------
dbutils.widgets.text("grid_table", "kseb_bronze.kseb_schema.grid_monthly")
grid = spark.table(dbutils.widgets.get("grid_table"))
display(grid.orderBy("month"))

# COMMAND ----------
from pyspark.sql import functions as F

display(grid.groupBy(F.year("month").alias("year")).agg(
    F.count("*").alias("rows"),
    F.countDistinct("month").alias("distinct_months"),
    F.min("month").alias("first_month"),
    F.max("month").alias("last_month"),
).orderBy("year"))

# COMMAND ----------
display(grid.groupBy("month").count().where(F.col("count") > 1))
