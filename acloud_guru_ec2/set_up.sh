#!/bin/bash

echo $MY_ENV_DIR
echo $AWS_ACCESS_KEY_ID


cd $MY_ENV_DIR/aws-ecs/word_press_ecs/security_group
. ./set_up.sh
cd $MY_ENV_DIR/aws-ecs/word_press_ecs/rds
. ./set_up.sh
