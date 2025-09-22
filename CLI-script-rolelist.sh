#!/bin/bash
# this is second version
# --- Configuration ---
# Your EC2 instance's public IP address or public DNS name
INSTANCE_IP="16.171.182.41"

# The path to your private key file (.pem)
KEY_PATH="/home/amit/Downloads/awstest.pem"

# The default username for the EC2 instance (e.g., "ec2-user" for Amazon Linux)
EC2_USER="ubuntu"

# --- Script ---
echo "Connecting to $INSTANCE_IP and listing IAM roles..."

# Use SSH to connect and execute the AWS CLI command
ssh -i "$KEY_PATH" "$EC2_USER@$INSTANCE_IP" 'aws iam list-roles --query "Roles[*].RoleName" --output text'

# Check if the SSH command was successful
if [ $? -eq 0 ]; then
    echo "IAM roles successfully listed."
else
    echo "An error occurred. Please check your connection details and permissions."
fi
