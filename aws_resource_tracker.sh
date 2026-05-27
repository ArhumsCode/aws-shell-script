#!/bin/bash


############################
# Author: Arhum Faysal
# Date: May 26th, 2026
#
# Version: v1
#
# This script will report the AWS resource usage.
############################

# AWS S3
# AWS EC2
# AWS Lambda
# AWS IAM Users
set -x

#list s3 buckets
echo "Print list of s3 buckets. Shows usage information."
aws s3 ls > resourceTracker

# list EC2 instances
echo "Print list of ec2 instances. Shows usage information."
aws ec2 describe-instances >> resourceTracker

# list Lambda functions
echo "Print list of lambda functions. Shows usage information."
aws lambda list-functions >> resourceTracker

#list IAM Users
echo "Print list of usernames"
aws iam list-users | jq '.Users[].UserName' >> resourceTracker
