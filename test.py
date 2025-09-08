from pyathena import connect
import pandas as pd

# Athena connection
conn = connect(
    region_name="eu-central-1",
    s3_staging_dir="s3://modern-analytics-pipeline-query-results/staging/",
    work_group="primary"
)

# Example query
query = "SELECT * FROM modern_analytics.nyc_taxi LIMIT 5"

# Fetch results into a pandas DataFrame
df = pd.read_sql(query, conn)

# Display results
print(df)