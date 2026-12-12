
#!/bin/bash

set -e

# AWS Configuration
AWS_REGION="us-east-1"

# Secrets Manager Configuration
SECRET_NAME="ServerlessDBSecret"
SECRET_DESCRIPTION="Credentials for serverless DB"

# Database Credentials
DB_MASTER_USERNAME="<USERNAME>"
DB_MASTER_PASSWORD="<SECURE_PASSWORD>"

echo "Creating Secrets Manager secret..."

SECRET_STRING=$(printf '{"username":"%s","password":"%s"}' \
    "$DB_MASTER_USERNAME" \
    "$DB_MASTER_PASSWORD")

aws secretsmanager create-secret \
    --name "$SECRET_NAME" \
    --description "$SECRET_DESCRIPTION" \
    --secret-string "$SECRET_STRING" \
    --region "$AWS_REGION"

echo "Secret created successfully."
