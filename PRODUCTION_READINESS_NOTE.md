# Production Readiness Note

This project was developed as part of the AWS 48-Hour Production Build Challenge.

## Implemented

* Infrastructure provisioned using Terraform.
* Custom VPC with public and private subnets across two Availability Zones.
* Internet Gateway and NAT Gateway configured.
* Application Load Balancer with Target Group and Health Checks.
* Auto Scaling Group using Launch Templates.
* Amazon Linux 2023 EC2 instances running NGINX.
* IAM Roles and Instance Profiles configured.
* Amazon S3 bucket with public access blocked.
* CloudWatch CPU and Status Check alarms.
* CloudWatch Log Groups for system and NGINX logs.
* CloudWatch Agent installed and configured through EC2 User Data.
* AWS Systems Manager (SSM) support enabled for secure instance management.
* Encrypted EBS volumes.
* Terraform variables, outputs, and documentation completed.

## Environment-Specific Configuration

HTTPS listener support has been included in the Terraform configuration.

To enable HTTPS, provide a valid ACM Certificate ARN in `terraform.tfvars`:

```
certificate_arn = "arn:aws:acm:REGION:ACCOUNT_ID:certificate/xxxxxxxx-xxxx-xxxx-xxxx-xxxxxxxxxxxx"
```

If no certificate ARN is provided, Terraform deploys only the HTTP listener while keeping the configuration valid.

## Validation Performed

The infrastructure was successfully validated using:

* terraform fmt
* terraform validate
* terraform plan
* terraform apply
* terraform destroy

During testing, the following were verified:

* Successful infrastructure deployment
* Healthy Application Load Balancer target group
* Auto Scaling Group instance creation
* CloudWatch alarms
* CloudWatch log groups and log streams
* S3 bucket creation
* Successful resource cleanup using Terraform destroy

## Notes

This project was designed following AWS best practices wherever practical within the scope and time constraints of the assignment while maintaining a fully reproducible Infrastructure-as-Code deployment.
