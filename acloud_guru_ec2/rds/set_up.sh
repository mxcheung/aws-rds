#!/bin/bash

# Get Subnet ID for Database Subnet AZ A
subnet_a=$(aws ec2 describe-subnets \
    --filters "Name=availability-zone,Values=us-east-1a" \
    --query "Subnets[0].SubnetId" --output text)

# Get Subnet ID for Database Subnet AZ B
subnet_b=$(aws ec2 describe-subnets \
    --filters "Name=availability-zone,Values=us-east-1b" \
    --query "Subnets[0].SubnetId" --output text)

# Get Subnet ID for Database Subnet AZ C
subnet_c=$(aws ec2 describe-subnets \
    --filters  "Name=availability-zone,Values=us-east-1c" \
    --query "Subnets[0].SubnetId" --output text)

echo "Create database subnet group -> aws rds create-db-subnet-group"

DB_SUBNET_GROUP_ID_OUTPUT=$(aws rds create-db-subnet-group \
    --db-subnet-group-name database-subnet-group \
    --db-subnet-group-description "Subnet group for RDS in us-east-1a, us-east-1b, us-east-1c" \
    --subnet-ids $subnet_a $subnet_b $subnet_c \
    --tags Key=Name,Value=database-subnet-group)

    
RDS_KMS_KEY_ID=$(aws kms describe-key \
    --key-id alias/aws/rds \
    --query 'KeyMetadata.Arn' \
    --output text)

echo "aws kms describe-key --> key-id alias/aws/rds"
echo $RDS_KMS_KEY_ID

echo "aws ec2 describe-security-groups -> database-sg"

DATABASE_SG_ID=$(aws ec2 describe-security-groups --filters Name=group-name,Values=rds-postgres-sg --query "SecurityGroups[0].GroupId" --output text)

echo $DATABASE_SG_ID

echo "Create the RDS Instance -> aws rds create-db-instance"

# Create the RDS Instance
CREATE_RDS_OUTPUT=$(aws rds create-db-instance \
    --db-instance-identifier postgres \
    --db-instance-class db.t3.medium \
    --db-name wordpress \
    --engine postgres \
    --engine-version 17.7  \
    --storage-type gp2 \
    --allocated-storage 20 \
    --kms-key-id $RDS_KMS_KEY_ID \
    --max-allocated-storage 1000 \
    --db-subnet-group-name database-subnet-group \
    --storage-encrypted \
    --backup-retention-period 0 \
    --vpc-security-group-ids $DATABASE_SG_ID \
    --master-username postgres  \
    --manage-master-user-password)
