#!/bin/bash
# --------------------------------------------------------------------
# Script Name : aws-resource-list.sh
# Purpose     : List AWS resources for a specified AWS service.
# Usage       : ./aws-resource-list.sh <region> <service_name>
# Example     : ./aws-resource-list.sh us-east-1 EC2
# --------------------------------------------------------------------

# -----------------------------
# Check if exactly 2 arguments are provided
# $#: Number of command-line arguments passed to the script
# -----------------------------
if [ $# -ne 2 ]; then
    echo "Usage: $0 <region> <service_name>"
    # $0 = Name of the script
    exit 1
fi

# -----------------------------
# Store command-line arguments into variables
# $1 = Region (e.g., us-east-1)
# $2 = Service Name (e.g., EC2)
# -----------------------------
REGION="$1"
SERVICE="$2"

# -----------------------------
# Check whether AWS CLI is installed
# command -v aws
#   Returns the location of aws command if installed.
# &> /dev/null
#   Redirects both standard output and standard error to /dev/null
# ! means NOT
# -----------------------------
if ! command -v aws &> /dev/null; then
    echo "AWS CLI is not installed. Please install it first."
    exit 1
fi

# -----------------------------
# Check whether AWS CLI is configured
# ~/.aws directory contains credentials and config files
# -d checks whether the directory exists
# -----------------------------
if [ ! -d "$HOME/.aws" ]; then
    echo "AWS CLI is not configured."
    echo "Run: aws configure"
    exit 1
fi

# -----------------------------
# Execute AWS CLI command based on service name
# case statement works like switch-case in other languages
# -----------------------------
case "$SERVICE" in

    # -------------------------------------------------------
    # List EC2 Instances
    # -------------------------------------------------------
    EC2)
        echo "Listing EC2 Instances..."
        aws ec2 describe-instances --region "$REGION"
        ;;

    # -------------------------------------------------------
    # List all S3 Buckets
    # S3 is a global service, so region is not required
    # -------------------------------------------------------
    S3)
        echo "Listing S3 Buckets..."
        aws s3api list-buckets
        ;;

    # -------------------------------------------------------
    # List RDS Databases
    # -------------------------------------------------------
    RDS)
        echo "Listing RDS Instances..."
        aws rds describe-db-instances --region "$REGION"
        ;;

    # -------------------------------------------------------
    # List DynamoDB Tables
    # -------------------------------------------------------
    DynamoDB)
        echo "Listing DynamoDB Tables..."
        aws dynamodb list-tables --region "$REGION"
        ;;

    # -------------------------------------------------------
    # List Lambda Functions
    # -------------------------------------------------------
    Lambda)
        echo "Listing Lambda Functions..."
        aws lambda list-functions --region "$REGION"
        ;;

    # -------------------------------------------------------
    # List EBS Volumes
    # -------------------------------------------------------
    EBS)
        echo "Listing EBS Volumes..."
        aws ec2 describe-volumes --region "$REGION"
        ;;

    # -------------------------------------------------------
    # List Classic Load Balancers
    # -------------------------------------------------------
    ELB)
        echo "Listing Elastic Load Balancers..."
        aws elb describe-load-balancers --region "$REGION"
        ;;

    # -------------------------------------------------------
    # List CloudFront Distributions
    # CloudFront is a global service
    # -------------------------------------------------------
    CloudFront)
        echo "Listing CloudFront Distributions..."
        aws cloudfront list-distributions
        ;;

    # -------------------------------------------------------
    # List CloudWatch Metrics
    # -------------------------------------------------------
    CloudWatch)
        echo "Listing CloudWatch Metrics..."
        aws cloudwatch list-metrics --region "$REGION"
        ;;

    # -------------------------------------------------------
    # List SNS Topics
    # -------------------------------------------------------
    SNS)
        echo "Listing SNS Topics..."
        aws sns list-topics --region "$REGION"
        ;;

    # -------------------------------------------------------
    # List SQS Queues
    # -------------------------------------------------------
    SQS)
        echo "Listing SQS Queues..."
        aws sqs list-queues --region "$REGION"
        ;;

    # -------------------------------------------------------
    # List Route53 Hosted Zones
    # Route53 is a global service
    # -------------------------------------------------------
    Route53)
        echo "Listing Route53 Hosted Zones..."
        aws route53 list-hosted-zones
        ;;

    # -------------------------------------------------------
    # List VPCs
    # -------------------------------------------------------
    VPC)
        echo "Listing VPCs..."
        aws ec2 describe-vpcs --region "$REGION"
        ;;

    # -------------------------------------------------------
    # List CloudFormation Stacks
    # -------------------------------------------------------
    CloudFormation)
        echo "Listing CloudFormation Stacks..."
        aws cloudformation list-stacks --region "$REGION"
        ;;

    # -------------------------------------------------------
    # List IAM Users
    # IAM is a global service
    # -------------------------------------------------------
    IAM)
        echo "Listing IAM Users..."
        aws iam list-users
        ;;

    # -------------------------------------------------------
    # If the user enters an invalid service name
    # * matches anything that doesn't match the above cases
    # -------------------------------------------------------
    *)
        echo "Invalid service name."
        echo ""
        echo "Supported Services:"
        echo "EC2"
        echo "S3"
        echo "RDS"
        echo "DynamoDB"
        echo "Lambda"
        echo "EBS"
        echo "ELB"
        echo "CloudFront"
        echo "CloudWatch"
        echo "SNS"
        echo "SQS"
        echo "Route53"
        echo "VPC"
        echo "CloudFormation"
        echo "IAM"
        exit 1
        ;;
esac