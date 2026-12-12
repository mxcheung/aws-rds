
#!/bin/bash

set -e

# AWS Configuration
AWS_REGION="us-east-1"

# Aurora Configuration
DB_CLUSTER_ARN="<DB_CLUSTER_ARN>"
DB_DATABASE="information_schema"

# Secrets Manager Configuration
SECRET_ARN="arn:aws:secretsmanager:us-east-1:391880501103:secret:ServerlessDBSecret-76zsFL"

# SQL Query
SQL_QUERY="SELECT * FROM information_schema.tables LIMIT 1"

echo "Executing SQL statement using RDS Data API..."

aws rds-data execute-statement \
    --resource-arn "$DB_CLUSTER_ARN" \
    --secret-arn "$SECRET_ARN" \
    --database "$DB_DATABASE" \
    --sql "$SQL_QUERY" \
    --region "$AWS_REGION"

echo "SQL statement executed."
