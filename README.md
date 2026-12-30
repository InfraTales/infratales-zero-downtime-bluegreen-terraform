# InfraTales | Zero-Downtime Deployments – Blue/Green on AWS (Terraform)

**A Blue/Green deployment reference architecture on AWS using Terraform, ALB weighted routing, Auto Scaling and CloudWatch alarms — designed to reduce deployment downtime. "Zero-downtime" is the design goal, not a guarantee, and rollback today is a manual script (see Limitations).**

```mermaid
graph TD
    User[User] -->|HTTPS| ALB[Application Load Balancer]
    subgraph VPC
        subgraph Public_Subnets
            ALB
            NAT[NAT Gateway]
        end
        subgraph Private_Subnets
            ASG_Blue[Blue ASG / EC2 v1]
            ASG_Green[Green ASG / EC2 v2]
        end
    end
    ALB -->|weighted| ASG_Blue
    ALB -->|weighted| ASG_Green
    ASG_Blue --> NAT
    ASG_Green --> NAT
    CW[CloudWatch alarms] -.-> ALB
```

Source: [`diagrams/architecture.mmd`](diagrams/architecture.mmd).

[![License: MIT](https://img.shields.io/badge/License-MIT-blue.svg)](LICENSE)
[![Terraform](https://img.shields.io/badge/Terraform-1.5+-purple.svg)](https://terraform.io)
[![AWS](https://img.shields.io/badge/AWS-Production-orange.svg)](https://aws.amazon.com)

## 🚀 Features

- **Weighted traffic shifting**: ALB target-group weights move traffic between Blue and Green in steps you control.
- **Manual rollback**: a CloudWatch 5xx alarm exists, but it has **no alarm actions wired**, so it does not shift traffic back by itself — rollback is running `terraform/scripts/rollback.sh` (see Limitations).
- **Immutable Infrastructure**: Fresh Auto Scaling Groups for every deployment (Blue/Green).
- **Secure by Design**: Private subnets, encrypted volumes, least privilege IAM, security groups.
- **Cost Optimized**: NAT Gateway sharing, spot instance support, auto-scaling policies.
- **Observability**: Pre-configured CloudWatch dashboards, alarms, and log groups.

## 🏗️ Architecture

This project deploys a complete Blue/Green architecture:
1. **ALB Layer**: Public Application Load Balancer with weighted listeners.
2. **Compute Layer**: Two Auto Scaling Groups (Blue & Green) in private subnets.
3. **Data Layer**: Encrypted S3 buckets and DynamoDB tables (optional state).
4. **Network Layer**: VPC with public/private isolation, NAT Gateway, and VPC Endpoints.

## 🛠️ Quick Start

### Prerequisites
- Terraform v1.5+
- AWS CLI v2
- jq

### Deploy
```bash
# 1. Initialize
cd terraform
terraform init

# 2. Plan
terraform plan -var-file="prod.tfvars"

# 3. Apply (Blue Environment)
terraform apply -var-file="prod.tfvars"
```

### Blue/Green Swap
```bash
# Args: <listener-arn> <blue-target-group-arn> <green-target-group-arn> <green-weight>
# Shift 10% of traffic to Green
./terraform/scripts/swap-traffic.sh "$LISTENER_ARN" "$BLUE_TG_ARN" "$GREEN_TG_ARN" 10

# Shift 100% of traffic to Green
./terraform/scripts/swap-traffic.sh "$LISTENER_ARN" "$BLUE_TG_ARN" "$GREEN_TG_ARN" 100

# Roll back to 100% Blue (manual)
./terraform/scripts/rollback.sh "$LISTENER_ARN" "$BLUE_TG_ARN" "$GREEN_TG_ARN"
```

## 💰 Cost Estimation (illustrative)

Modelled estimate for illustration, not a measured bill — re-price for your Region, instance sizes and traffic before budgeting.

| Resource | Type | Monthly Cost (Est.) | Note |
|:---|:---|:---|:---|
| **ALB** | Application LB | $16.00 / ₹1,300 | Base price + LCU |
| **NAT Gateway** | Managed NAT | $32.00 / ₹2,600 | 1 per AZ (optimizable) |
| **EC2** | t3.medium | $29.00 / ₹2,400 | Per instance (spot cheaper) |
| **CloudWatch** | Metrics/Logs | $5.00 / ₹400 | Alarms & Dashboard |
| **Total** | | **~$82.00 / ₹6,700** | *Varies by traffic* |

## ⚠️ Limitations (read before relying on this)

- **Rollback is manual, not automated.** The CloudWatch high-5xx alarm in `terraform/monitoring/alarms.tf` defines no `alarm_actions`, so nothing shifts traffic back automatically. An operator must run `terraform/scripts/rollback.sh`. Wiring the alarm to SNS/Lambda that runs the rollback is the obvious next step, but it is not in this repo today.
- **"Zero-downtime" is a goal, not a guarantee.** Weighted ALB shifts reduce deployment disruption, but connection draining, health-check timing, app warm-up and database/schema changes can still cause errors during a swap. Test with your workload.
- **Tests are thin.** CI runs `terraform fmt`/`validate` plus security/doc checks; it does **not** run the Terratest suite (which would apply/destroy real AWS resources) and the Python unit test is a placeholder assertion. Treat deployment behaviour as unverified by CI.
- Cost figures above are illustrative estimates, not measured bills.

## 🛡️ Security

- **Encryption**: KMS used for EBS, S3, and RDS.
- **Network**: No public SSH access. Session Manager enabled.
- **IAM**: Granular permissions for ASG and CodeDeploy.

## 👤 Author

**Rahul Ladumor** - Founder of InfraTales

- 🌐 Portfolio: [rahulladumor.com](https://rahulladumor.com)
- ☁️ Blog: [acloudwithrahul.in](https://www.acloudwithrahul.in)
- 💼 GitHub: [@rahulladumor](https://github.com/rahulladumor)
- 🏢 Organization: [InfraTales](https://github.com/InfraTales)
- 📧 Email: rahul.ladumor@infratales.com
- 💬 LinkedIn: [linkedin.com/in/rahulladumor](https://www.linkedin.com/in/rahulladumor)

## 🤝 Contributing

See [CONTRIBUTING.md](CONTRIBUTING.md) for guidelines.

---

<div align="center">

**Built with ❤️ by [InfraTales](https://github.com/InfraTales)**

<a href="https://infratales.com">Website</a> •
<a href="https://infratales.com/projects">Projects</a> •
<a href="https://infratales.com/premium">Premium</a> •
<a href="https://infratales.com/newsletter">Newsletter</a>

</div>
