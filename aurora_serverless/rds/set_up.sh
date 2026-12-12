
#!/bin/bash

set -e

# AWS Configuration
AWS_REGION="us-east-1"

# Aurora Configuration
DB_CLUSTER_IDENTIFIER="serverlessdb"
DB_ENGINE="aurora-mysql"
DB_ENGINE_VERSION="5.7"
DB_ENGINE_MODE="serverless"

# Credentials
DB_MASTER_USERNAME=admin
DB_MASTER_PASSWORD=adminstrong12345

# Network Configuration
DB_SUBNET_GROUP_NAME=serverlessdbsubnet

# Serverless Scaling Configuration
MIN_CAPACITY=2
MAX_CAPACITY=4
AUTO_PAUSE=false
TIMEOUT_ACTION="ForceApplyCapacityChange"

# Create Aurora Serverless Cluster
aws rds create-db-cluster \
    --db-cluster-identifier "$DB_CLUSTER_IDENTIFIER" \
    --engine "$DB_ENGINE" \
    --engine-version "$DB_ENGINE_VERSION" \
    --engine-mode "$DB_ENGINE_MODE" \
    --master-username "$DB_MASTER_USERNAME" \
    --master-user-password "$DB_MASTER_PASSWORD" \
    --db-subnet-group-name "$DB_SUBNET_GROUP_NAME" \
    --scaling-configuration \
        "MinCapacity=$MIN_CAPACITY,MaxCapacity=$MAX_CAPACITY,AutoPause=$AUTO_PAUSE,TimeoutAction=$TIMEOUT_ACTION" \
    --enable-http-endpoint \
    --region "$AWS_REGION"


