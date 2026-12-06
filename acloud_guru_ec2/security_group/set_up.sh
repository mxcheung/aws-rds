#!/bin/bash


# Assign the VPC ID to a variable
VPC_ID=$(aws ec2 describe-vpcs --query "Vpcs[?Tags[?Key=='Network' && Value=='Public']].{VpcId:VpcId}" --output text)

echo $VPC_ID

EC2_INSTANCE_ID=$(aws ec2 describe-instances \
  --filters \
    "Name=tag:aws:cloudformation:logical-id,Values=PublicInstanceNode0" \
    "Name=instance-state-name,Values=running" \
  --query "Reservations[].Instances[].InstanceId" \
  --output text \
  --region us-east-1)

echo $EC2_INSTANCE_ID

RDS_SG_ID=$(aws ec2 create-security-group \
  --group-name rds-postgres-sg \
  --description "Allow PostgreSQL from EC2" \
  --vpc-id "$VPC_ID" \
  --query GroupId \
  --output text)

echo "RDS Security Group: $RDS_SG_ID"

EC2_SG_ID=$(aws ec2 describe-instances \
  --instance-ids "$EC2_INSTANCE_ID" \
  --query "Reservations[0].Instances[0].SecurityGroups[0].GroupId" \
  --output text)

INGRESS_RULE_ID=$(aws ec2 authorize-security-group-ingress \
  --group-id "$RDS_SG_ID" \
  --protocol tcp \
  --port 5432 \
  --source-group "$EC2_SG_ID" \
  --query "SecurityGroupRules[0].SecurityGroupRuleId" \
  --output text)

echo "Ingress Rule ID: $INGRESS_RULE_ID"


