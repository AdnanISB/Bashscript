#!/bin/bash


INSTANCE_TYPE="t2.micro"
AMI_ID="ami-0360c520857e3138f"
KEY_NAME="cloud_adnan"
SECURITY_GROUP_ID="sg-00050b745f96cef90"
INSTANCE_NAME="MiseAcademy-Instance"

aws ec2 run-instances \
  --image-id $AMI_ID \
  --instance-type $INSTANCE_TYPE \
  --key-name $KEY_NAME \
  --security-group-ids $SECURITY_GROUP_ID \
  --tag-specifications "ResourceType=instance,Tags=[{Key=Name,Value=$INSTANCE_NAME}]" \
  >/dev/null 2>&1

echo "✅ EC2 instance '$INSTANCE_NAME' launched successfully."

