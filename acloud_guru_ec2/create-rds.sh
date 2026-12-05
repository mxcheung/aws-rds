
#!/bin/bash
set -euo pipefail

# ==========================================
# Configuration
# ==========================================

EC2_INSTANCE_ID="${1:?Usage: ./create-rds.sh <ec2-instance-id> <subnet-id-1,subnet-id-2>}"

SUBNET_IDS="${2:?Provide at least two private subnet IDs}"

DB_IDENTIFIER="devtest-postgres"
DB_NAME="devtest"
DB_USERNAME="postgres"
DB_CLASS="db.t3.medium"
DB_STORAGE=20
DB_STORAGE_TYPE="gp2"
DB_PORT=5432

REGION="${AWS_REGION:-us-east-1}"

# ==========================================
# Check dependencies
# ==========================================

command -v aws >/dev/null || {
    echo "AWS CLI is required"
    exit 1
}

command -v jq >/dev/null || {
    echo "jq is required"
    exit 1
}

aws sts get-caller-identity --region "$REGION" >/dev/null

# ==========================================
# Get EC2 network configuration
# ==========================================

echo "Getting EC2 configuration..."

EC2_INFO=$(aws ec2 describe-instances \
    --instance-ids "$EC2_INSTANCE_ID" \
    --region "$REGION" \
    --query 'Reservations[0].Instances[0]' \
    --output json)

VPC_ID=$(echo "$EC2_INFO" | jq -r '.VpcId')

EC2_SG=$(echo "$EC2_INFO" | \
    jq -r '.SecurityGroups[0].GroupId')

echo "VPC: $VPC_ID"
echo "EC2 Security Group: $EC2_SG"

# ==========================================
# Create DB subnet group
# ==========================================

SUBNET_GROUP="${DB_IDENTIFIER}-subnet-group"

echo "Creating DB subnet group..."

IFS=',' read -ra SUBNET_ARRAY <<< "$SUBNET_IDS"

aws rds create-db-subnet-group \
    --db-subnet-group-name "$SUBNET_GROUP" \
    --db-subnet-group-description "DevTest PostgreSQL subnet group" \
    --subnet-ids "${SUBNET_ARRAY[@]}" \
    --region "$REGION" || {
        echo "Subnet group creation failed. Check whether it already exists."
        exit 1
    }

# ==========================================
# Create RDS security group
# ==========================================

echo "Creating RDS security group..."

RDS_SG=$(aws ec2 create-security-group \
    --group-name "${DB_IDENTIFIER}-sg" \
    --description "PostgreSQL access from EC2" \
    --vpc-id "$VPC_ID" \
    --region "$REGION" \
    --query 'GroupId' \
    --output text)

echo "RDS Security Group: $RDS_SG"

# Allow PostgreSQL from EC2 only

aws ec2 authorize-security-group-ingress \
    --group-id "$RDS_SG" \
    --protocol tcp \
    --port "$DB_PORT" \
    --source-group "$EC2_SG" \
    --region "$REGION"

# ==========================================
# Get master password securely
# ==========================================

read -rsp "Enter PostgreSQL master password: " DB_PASSWORD
echo

read -rsp "Confirm PostgreSQL master password: " DB_PASSWORD_CONFIRM
echo

if [[ "$DB_PASSWORD" != "$DB_PASSWORD_CONFIRM" ]]; then
    echo "Passwords do not match"
    exit 1
fi

if [[ ${#DB_PASSWORD} -lt 8 ]]; then
    echo "Password must be at least 8 characters"
    exit 1
fi

# ==========================================
# Create RDS instance
# ==========================================

echo "Creating PostgreSQL RDS instance..."

TEMP_JSON=$(mktemp)
chmod 600 "$TEMP_JSON"

trap 'rm -f "$TEMP_JSON"; unset DB_PASSWORD DB_PASSWORD_CONFIRM' EXIT

jq -n \
    --arg id "$DB_IDENTIFIER" \
    --arg db "$DB_NAME" \
    --arg username "$DB_USERNAME" \
    --arg password "$DB_PASSWORD" \
    --arg class "$DB_CLASS" \
    --arg storage_type "$DB_STORAGE_TYPE" \
    --arg subnet_group "$SUBNET_GROUP" \
    --arg sg "$RDS_SG" \
    --arg region "$REGION" \
    --argjson storage "$DB_STORAGE" \
    '{
        DBInstanceIdentifier: $id,
        Engine: "postgres",
        DBName: $db,
        MasterUsername: $username,
        MasterUserPassword: $password,
        DBInstanceClass: $class,
        AllocatedStorage: $storage,
        StorageType: $storage_type,
        Port: 5432,
        DBSubnetGroupName: $subnet_group,
        VpcSecurityGroupIds: [$sg],
        PubliclyAccessible: false,
        MultiAZ: false,
        BackupRetentionPeriod: 1,
        DeletionProtection: false,
        Tags: [
            {Key: "Environment", Value: "DevTest"},
            {Key: "ManagedBy", Value: "AWS-CLI"}
        ]
    }' > "$TEMP_JSON"

aws rds create-db-instance \
    --cli-input-json "file://$TEMP_JSON" \
    --region "$REGION"

unset DB_PASSWORD DB_PASSWORD_CONFIRM

# ==========================================
# Wait for RDS
# ==========================================

echo "Waiting for RDS instance..."

aws rds wait db-instance-available \
    --db-instance-identifier "$DB_IDENTIFIER" \
    --region "$REGION"

# ==========================================
# Display endpoint
# ==========================================

echo "RDS deployment completed!"

aws rds describe-db-instances \
    --db-instance-identifier "$DB_IDENTIFIER" \
    --region "$REGION" \
    --query 'DBInstances[0].{
        Identifier:DBInstanceIdentifier,
        Endpoint:Endpoint.Address,
        Port:Endpoint.Port,
        Status:DBInstanceStatus,
        Engine:Engine,
        Class:DBInstanceClass,
        Storage:AllocatedStorage,
        StorageType:StorageType
    }' \
    --output table
