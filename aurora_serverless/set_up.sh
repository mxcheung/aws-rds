#!/bin/bash

echo $MY_ENV_DIR
echo $AWS_ACCESS_KEY_ID

cd $MY_ENV_DIR/aws-rds/aurora_serverless/secrets
. ./set_up.sh
cd $MY_ENV_DIR/aws-rds/aurora_serverless/rds
. ./set_up.sh
