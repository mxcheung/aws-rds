


aws rds create-db-cluster --engine-version 5.7 --db-cluster-identifier serverlessdb --engine-mode serverless --engine aurora-mysql --master-username <USERNAME> --master-user-password <SECURE_PASSWORD> --db-subnet-group-name <DB_SUBNET_NAME> --scaling-configuration MinCapacity=2,MaxCapacity=4,AutoPause=false,TimeoutAction=ForceApplyCapacityChange --enable-http-endpoint --region us-east-1

