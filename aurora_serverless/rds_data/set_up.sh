


aws rds-data execute-statement --resource-arn <DB_CLUSTER_ARN> --secret-arn arn:aws:secretsmanager:us-east-1:391880501103:secret:ServerlessDBSecret-76zsFL --database information_schema --sql "select * from information_schema.tables LIMIT 1" --region us-east-1

