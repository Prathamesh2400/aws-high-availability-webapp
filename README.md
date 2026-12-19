# Highly Available Web Application on AWS

A Terraform portfolio project for a two-Availability-Zone web architecture. It is designed to demonstrate network segmentation, load balancing, private application compute, horizontal scaling and basic monitoring.

## Key design points

- VPC spanning two Availability Zones with public and private subnet tiers.
- Internet-facing Application Load Balancer in public subnets.
- Linux EC2 application instances in private subnets, managed by a Launch Template and Auto Scaling Group.
- Security-group separation: application traffic should be accepted from the ALB security group, not directly from the internet.
- NAT gateways provide outbound access from private instances when required.
- CloudWatch monitoring and an example CPU alarm.

## Prerequisites

- Terraform 1.6 or newer
- AWS CLI v2
- An AWS account and an IAM identity with permissions for the resources defined in the Terraform configuration

## Deploy

From this directory:

```
cp terraform.tfvars.example terraform.tfvars
terraform init
terraform validate
terraform plan -out=tfplan
terraform apply tfplan
```

## Cleanup

```
terraform destroy
```
