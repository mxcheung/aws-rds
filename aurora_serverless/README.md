# Aurora

Creating and Connecting to an Aurora Serverless Database via CLI
Introduction
Aurora Serverless is an excellent choice for your relational database workloads without needing to worry about scaling, disaster recovery, or maintenance. In this lab, we use the AWS CLI to create an Aurora Serverless (MySQL) database and show how we can run queries against it using the RDS Data API. All of this will be done from the command line.



# create aws_access_key_id and aws_secret_access_key via cloudshell
```
git clone https://github.com/mxcheung/aws-rds.git
cd /home/ec2-user/environment/aws-rds/aurora_serverless

response=$(aws iam create-access-key --output json)

# Write the response to a JSON file
echo "$response" > access-key-response.json

# Extract AccessKeyId and SecretAccessKey from the response file
access_key_id=$(jq -r '.AccessKey.AccessKeyId' access-key-response.json)
secret_access_key=$(jq -r '.AccessKey.SecretAccessKey' access-key-response.json)

# Print the extracted values (optional)
echo "AccessKeyId: $access_key_id"
echo "SecretAccessKey: $secret_access_key"

export MY_ENV_DIR="$HOME/environment"
cd $MY_ENV_DIR/aws-ecs/word_press_ecs/
. ./set_up.sh
```


# step 1 - quickstart
```
git clone https://github.com/mxcheung/aws-rds.git
cd /home/ec2-user/environment/aws-rds/aurora_serverless
. ./set_up.sh

export AWS_ACCESS_KEY_ID=AKIAZESXXXXXXXXXXXXXXX
export AWS_SECRET_ACCESS_KEY=4mWan3ZPXXXXXXXX
git clone https://github.com/mxcheung/aws-rds.git
export MY_ENV_DIR="$HOME/environment"
cd $MY_ENV_DIR/aws-rds/aurora_serverless/
. ./set_up.sh


```




cd /home/cloudshell-user/aws-ecs/word_press_ecs/user_credentials/
. ./set_up.sh
cd /home/cloudshell-user/aws-ecs/word_press_ecs/
. ./set_up.sh

```
