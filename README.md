# AWS Production Build Challenge

## Architecture Diagram

![Architecture Diagram](diagrams/architecture-diagram.png)

---

## Repository Structure

```
.
├── provider.tf
├── variables.tf
├── terraform.tfvars
├── vpc.tf
├── networking.tf
├── subnets.tf
├── security_groups.tf
├── compute.tf
├── alb.tf
├── autoscaling.tf
├── monitoring.tf
├── budget.tf
├── storage.tf
├── outputs.tf
├── README.md
├── PRODUCTION_READINESS_NOTE.md
├── diagrams
│   └── architecture-diagram.png
└── .gitignore

```

---

## Deployment Steps

1. Clone the repository.

```
git clone <repository-url>
cd aws-production-build-challenge
```

2. Initialize Terraform.

```
terraform init
```

3. Validate the configuration.

```
terraform validate
```

4. Review the execution plan.

```
terraform plan
```

5. Deploy the infrastructure.

```
terraform apply
```

6. Access the application using the ALB DNS name displayed in the outputs.

7. Destroy the infrastructure after testing.

```
terraform destroy
```

---

## Architecture Decisions

- Used a custom VPC to isolate application resources.
- Deployed resources across two Availability Zones for high availability.
- Placed EC2 instances in private subnets to improve security.
- Used a NAT Gateway for outbound internet access from private instances.
- Used an Application Load Balancer to distribute traffic.
- Used an Auto Scaling Group to maintain application availability.
- Attached IAM Roles instead of storing AWS credentials on instances.
- Enabled encrypted EBS volumes.
- Configured CloudWatch Alarms and CloudWatch Logs for monitoring.
- Used AWS Systems Manager Session Manager for secure administration without SSH.

---

## Security Measures

- Private EC2 instances with no public IP addresses.
- Principle of least privilege using IAM Roles.
- SSM Session Manager used instead of SSH.
- Encrypted EBS volumes.
- Security Groups restrict traffic to required ports only.
- Public access blocked on the S3 bucket.
- No AWS credentials stored in the repository.
- CloudWatch monitoring enabled.

---

## Cost Estimation

Estimated Monthly Cost

- EC2 (2 × t2.micro): ~$16/month
- Application Load Balancer: ~$18/month
- NAT Gateway (including associated networking): ~$32/month
- Amazon S3: <$1/month
- CloudWatch (Logs & Alarms): ~$2/month
- Data Transfer: Variable

Resources such as VPC, Subnets, Route Tables, Internet Gateway, Security Groups, IAM Roles, Launch Templates, and Auto Scaling Groups do not incur separate charges and are therefore not included in the estimate.

Estimated Total: ~$65–70/month

---

## Cost Optimization Recommendations

- Replace t2.micro with t4g.micro (Graviton) where supported.
- Purchase Compute Savings Plans for long-running workloads.
- Resize EC2 instances based on utilization.
- Use lifecycle policies for CloudWatch Logs.
- Delete unused resources after testing.

---

## Scaling Strategy

- Minimum instances: 2
- Desired instances: 2
- Maximum instances: 4

Application traffic is distributed through the Application Load Balancer. The Auto Scaling Group maintains the minimum number of healthy instances and automatically replaces unhealthy instances.

CloudWatch alarms monitor CPU utilization and EC2 status checks to improve operational visibility.

---

## Prerequisites

Before deployment, configure AWS credentials locally.

```bash
aws configure
```

Required AWS services permissions:

- EC2
- VPC
- IAM
- Auto Scaling
- CloudWatch
- S3
- Systems Manager
- AWS Budgets

---

