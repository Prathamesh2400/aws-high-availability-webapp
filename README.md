# Highly Available Web Application on AWS

A Terraform portfolio project for a two-Availability-Zone web architecture. It is designed to demonstrate network segmentation, load balancing, private application compute, horizontal scaling and basic monitoring.

## Architecture

```mermaid
flowchart TB
  U[Internet users] --> ALB[Internet-facing Application Load Balancer]
  IGW[Internet Gateway] --- ALB
  subgraph VPC[VPC across two Availability Zones]
    subgraph AZA[Availability Zone A]
      PUBA[Public subnet A]
      NATA[NAT Gateway A]
      PRIA[Private subnet A]
      ECA[EC2 instance - Auto Scaling]
      PUBA --- NATA
      PRIA --- ECA
    end
    subgraph AZB[Availability Zone B]
      PUBB[Public subnet B]
      NATB[NAT Gateway B]
      PRIB[Private subnet B]
      ECB[EC2 instance - Auto Scaling]
      PUBB --- NATB
      PRIB --- ECB
    end
    ALB --> ECA
    ALB --> ECB
    ECA --> CW[CloudWatch metrics and alarm]
    ECB --> CW
  end
  NATA --> IGW
  NATB --> IGW
```

The diagram describes the intended design. Confirm the actual Terraform resources and outputs in the code before treating every component as deployed.

## Key design points

- VPC spanning two Availability Zones with public and private subnet tiers.
- Internet-facing Application Load Balancer in public subnets.
- Linux EC2 application instances in private subnets, managed by a Launch Template and Auto Scaling Group.
- Security-group separation: application traffic should be accepted from the ALB security group, not directly from the internet.
- NAT gateways provide outbound access from private instances when required.
- CloudWatch monitoring and an example CPU alarm.

## Repository contents

Terraform configuration and sample web content are maintained in this folder. Review the files and example variable values before deployment; do not commit real credentials, private keys or populated local state files.

## Prerequisites

- Terraform 1.6 or newer
- AWS CLI v2
- An AWS account and an IAM identity with permissions for the resources defined in the Terraform configuration
- A default AWS region with at least two available Availability Zones

## Deploy

From this directory:

```bash
cp terraform.tfvars.example terraform.tfvars
# Edit terraform.tfvars and review every value.
terraform init
terraform fmt -check
terraform validate
terraform plan -out=tfplan
# Review the plan and expected costs before creating resources.
terraform apply tfplan
```

If the example variable file has different required inputs, follow the variable declarations in the Terraform files. Never paste access keys into Terraform files or commit `terraform.tfvars`.

After deployment, inspect the Terraform outputs and open the ALB DNS output in a browser. Verify the target group health and confirm that the application responds. Record the actual test result and date in your project notes.

## Validation checklist

- [ ] `terraform fmt -check` passes
- [ ] `terraform validate` passes
- [ ] Terraform plan reviewed
- [ ] ALB target group reports healthy targets
- [ ] Application responds through the ALB DNS name
- [ ] Instances are not directly exposed to inbound internet traffic
- [ ] CloudWatch alarm and metrics are visible

## Cleanup and cost warning

```bash
terraform destroy
```

NAT Gateways, load balancers, public IPv4 addresses and EC2 instances can incur charges even when idle. Destroy resources when finished and verify that no billable resources remain. This is a learning baseline, not a production-hardened design. Production use needs HTTPS with ACM, WAF where appropriate, patch management, secrets management, tighter IAM and operational alerting.

## Evidence and screenshots

No deployment screenshots are claimed in this repository. After a successful deployment, add genuine, non-sensitive screenshots such as:
1. Architecture deployed / VPC resource map.
2. ALB target group showing healthy targets.
3. Application page served through the ALB.
4. CloudWatch alarm or dashboard.

Remove account IDs, public IPs and other sensitive details before publishing screenshots.
