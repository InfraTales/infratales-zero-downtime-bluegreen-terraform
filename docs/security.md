# Security Notes

This document describes what the current Terraform code actually provisions. It does not make broader security claims.

## Network Exposure

- The ALB security group allows inbound HTTP on port 80 from `0.0.0.0/0`
- Blue and green application security groups allow inbound port 8080 from the ALB security group only
- Private subnets route outbound internet traffic through a single NAT gateway

## Instance Access

- EC2 instances receive the `AmazonSSMManagedInstanceCore` managed policy
- No SSH ingress rules are created in Terraform
- Session Manager is the intended access path if additional SSM setup exists in the target account

## What Is Not Provisioned

- TLS certificates or HTTPS listeners
- WAF
- security event forwarding
- patch management automation
- secrets retrieval logic
- IAM boundaries beyond the minimal instance-profile and pipeline-role resources in the repo

## Operational Warnings

- User data installs packages directly at boot time. Review that behavior before using the repo in a tightly controlled environment.
- The example `cicd` module creates IAM roles and deployment resources that should be reviewed before use in a shared account.
- If you need stronger controls, extend the repo and document the resulting security posture explicitly.
