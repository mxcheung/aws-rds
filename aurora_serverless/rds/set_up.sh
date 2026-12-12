#!/bin/bash

set -e

# AWS Configuration
AWS_REGION="us-east-1"

# Aurora Configuration
DB_CLUSTER_IDENTIFIER="serverlessdb"
DB_INSTANCE_IDENTIFIER="serverlessdb-instance"
DB_ENGINE="aurora-mysql"
DB_ENGINE_VERSION="8.0.mysql_aurora.3.09.0"
DB_ENGINE_MODE="provisioned"

# Credentials
DB_MASTER_USERNAME="admin"
DB_MASTER_PASSWORD="adminstrong12345"

# Network Configuration
DB_SUBNET_GROUP_NAME="serverlessdbsubnet"

# Serverless v2 Scaling Configuration (ACUs)
MIN_CAPACITY=2
MAX_CAPACITY=4

echo "Creating Aurora Serverless v2 cluster..."

aws rds create-db-cluster \
    --db-cluster-identifier "$DB_CLUSTER_IDENTIFIER" \
    --engine "$DB_ENGINE" \
    --engine-version "$DB_ENGINE_VERSION" \
    --engine-mode provisioned \
    --master-username "$DB_MASTER_USERNAME" \
    --master-user-password "$DB_MASTER_PASSWORD" \
    --db-subnet-group-name "$DB_SUBNET_GROUP_NAME" \
    --serverless-v2-scaling-configuration \
        "MinCapacity=$MIN_CAPACITY,MaxCapacity=$MAX_CAPACITY" \
    --enable-http-endpoint \
    --region "$AWS_REGION"

echo "Creating Aurora Serverless v2 DB instance..."

aws rds create-db-instance \
    --db-instance-identifier "$DB_INSTANCE_IDENTIFIER" \
    --db-cluster-identifier "$DB_CLUSTER_IDENTIFIER" \
    --engine "$DB_ENGINE" \
    --db-instance-class db.serverless \
    --region "$AWS_REGION"

echo "Aurora Serverless v2 deployment initiated."
