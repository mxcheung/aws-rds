# aws-rds

step 1 - quickstart


```
response=$(aws iam create-access-key --output json)

# Write the response to a JSON file
echo "$response" > access-key-response.json

# Extract AccessKeyId and SecretAccessKey from the response file
access_key_id=$(jq -r '.AccessKey.AccessKeyId' access-key-response.json)
secret_access_key=$(jq -r '.AccessKey.SecretAccessKey' access-key-response.json)

# Print the extracted values (optional)
echo "AccessKeyId: $access_key_id"
echo "SecretAccessKey: $secret_access_key"


export AWS_ACCESS_KEY_ID=AKIAZESXXXXXXXXXXXXXXX
export AWS_SECRET_ACCESS_KEY=4mWan3ZPXXXXXXXX
git clone https://github.com/mxcheung/aws-rds.git
export MY_ENV_DIR="$HOME/environment"
cd $MY_ENV_DIR/aws-rds/acloud_guru_ec2/
. ./set_up.sh
```



# Deploy an RDS Instance

# Introduction
In this lab, you are asked to deploy a simple RDS instance. After completing this lab, students will have hands-on experience deploying a simple RDS instance using the AWS web console.

## Deploy RDS Instance
In the search bar on top of the AWS Management Console, enter rds to search for the RDS service.
From the search results, select RDS.
Click the Create database button.
Under Chose a database creation method, select Standard create.
Under Engine options, select PostgreSQL.
Under Templates, select Dev/Test.
Under Availability and durability, select Single DB instance.
Under Master password, enter an easy-to-remember password of your choice.
Type it again under Confirm master password.
Under Instance configuration, select Burstable classes (includes t classes).

### In the dropdown menu, select db.t3.medium.
Under Storage, select General Purpose SSD (gp2) from the dropdown menu.
Under Connectivity, select Connect to an EC2 compute resource.

## In the EC2 instance dropdown menu, select the existing instance.
Under DB subnet group, select Automatic setup.
Under VPC security group (firewall), select Create new.
Click the Create database button. This can take a few minutes to finish.


```
cloud_user@ip-10-0-0-101:~$ psql -U postgres -h database-1.cexq2oa26cmp.us-east-1.rds.amazonaws.com
Password for user postgres:
psql (15.2 (Ubuntu 15.2-1.pgdg18.04+1), server 18.3)
WARNING: psql major version 15, server major version 18.
         Some psql features might not work.
SSL connection (protocol: TLSv1.3, cipher: TLS_AES_256_GCM_SHA384, compression: off)
Type "help" for help.

postgres=>
```





```
cloud_user@ip-10-0-0-101:~$ psql -U postgres -h postgres.cptghpaqdegs.us-east-1.rds.amazonaws.com postgres
Password for user postgres:
psql (15.2 (Ubuntu 15.2-1.pgdg18.04+1), server 18.3)
WARNING: psql major version 15, server major version 18.
         Some psql features might not work.
SSL connection (protocol: TLSv1.3, cipher: TLS_AES_256_GCM_SHA384, compression: off)
Type "help" for help.

postgres=>
```



