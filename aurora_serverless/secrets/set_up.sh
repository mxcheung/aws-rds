
#!/bin/bash

set -Eeuo pipefail

# ==========================================
# AWS Configuration
# ==========================================
AWS_REGION="us-east-1"

# ==========================================
# Secrets Manager Configuration
# ==========================================
SECRET_NAME="ServerlessDBSecret"
SECRET_DESCRIPTION="Credentials for serverless DB"

# ==========================================
# Database Credentials
# ==========================================
DB_MASTER_USERNAME="admin"
DB_MASTER_PASSWORD="adminstrong12345"

# ==========================================
# Functions
# ==========================================
log() {
    echo "[$(date '+%Y-%m-%d %H:%M:%S')] $*"
}

# ==========================================
# Main
# ==========================================
log "Checking Secrets Manager secret: ${SECRET_NAME}"

SECRET_STRING=$(printf '{"username":"%s","password":"%s"}' \
    "$DB_MASTER_USERNAME" \
    "$DB_MASTER_PASSWORD")

if aws secretsmanager describe-secret \
    --secret-id "$SECRET_NAME" \
    --region "$AWS_REGION" >/dev/null 2>&1; then

    log "Secret already exists. Updating secret value..."

    aws secretsmanager put-secret-value \
        --secret-id "$SECRET_NAME" \
        --secret-string "$SECRET_STRING" \
        --region "$AWS_REGION" >/dev/null

    log "Secret updated successfully."

else

    log "Secret does not exist. Creating..."

    aws secretsmanager create-secret \
        --name "$SECRET_NAME" \
        --description "$SECRET_DESCRIPTION" \
        --secret-string "$SECRET_STRING" \
        --region "$AWS_REGION" >/dev/null

    log "Secret created successfully."

fi

log "Secrets Manager configuration completed."
