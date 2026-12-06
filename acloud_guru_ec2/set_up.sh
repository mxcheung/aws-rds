#!/bin/bash

echo $MY_ENV_DIR
echo $AWS_ACCESS_KEY_ID


cd $MY_ENV_DIR/aws-rds/acloud_guru_ec2/security_group
. ./set_up.sh
cd $MY_ENV_DIR/aws-rds/acloud_guru_ec2/rds
. ./set_up.sh
