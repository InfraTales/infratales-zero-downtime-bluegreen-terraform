# Cost Notes

This repository does not include measured cost benchmarks. Any public cost claim should be derived from the AWS Pricing Calculator for the exact region, instance type, and traffic profile you intend to run.

## Primary Cost Drivers

| Component | Present In Code | Cost Impact |
|---|---|---|
| ALB | Yes | Fixed hourly cost plus LCU usage |
| NAT Gateway | Yes | One of the largest always-on network costs in this repo |
| EC2 Auto Scaling Groups | Yes | Directly affected by `instance_type`, `blue_capacity`, and `green_capacity` |
| EBS root volumes | Yes | Scales with instance count |
| CloudWatch alarm and dashboard | Yes | Low, but not zero |
| CodePipeline and CodeDeploy | Yes | Additional operational cost if used |
| Data transfer | Indirect | Depends on workload and ALB traffic patterns |

## Practical Cost Guidance

- The cheapest safe validation path is to keep `green_capacity=0` until you are ready to exercise a cutover.
- A long-lived green environment doubles the EC2 and EBS portion of the stack.
- The single NAT gateway keeps the configuration simpler and cheaper than per-AZ NAT, but it remains a meaningful fixed monthly cost.
- If you only need a lab or demo environment, shorten runtime and tear the stack down aggressively.

## Before Publishing A Cost Claim

Capture:

- region
- instance type
- blue and green capacities
- expected request volume
- expected ALB data transfer
- whether CodePipeline and CodeDeploy are enabled in the target environment
