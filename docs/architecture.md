# Architecture

## Overview

This repository implements a single-region blue/green baseline on AWS with Terraform. The current implementation focuses on infrastructure shape and manual cutover operations rather than a complete software delivery platform.

## Modules In Scope

- `networking`: VPC, two public subnets, two private subnets, internet gateway, one NAT gateway, route tables, and the ALB security group
- `loadbalancer`: an internet-facing ALB, separate blue and green target groups, and one weighted HTTP listener
- `blue` and `green`: launch templates, instance profiles, security groups, and Auto Scaling Groups for each environment
- `monitoring`: one CloudWatch dashboard and one ALB 5xx alarm
- `cicd`: example CodeDeploy and CodePipeline resources

## Request Path

1. A client reaches the public ALB on port 80.
2. The ALB listener forwards traffic across the blue and green target groups according to `traffic_distribution`.
3. Each target group points at the corresponding Auto Scaling Group in private subnets.
4. EC2 instances boot with Apache and serve a simple environment-specific page.

## Current Design Boundaries

- Weighted forwarding is implemented at the ALB listener only.
- Health checks are target-group based and use `/health`.
- The monitoring module creates visibility into ALB traffic and one high-5xx alarm.
- The repo does not provision HTTPS, Route53, or application deployment packaging.

## Why This Repo Is Still Experimental

- The example CI/CD resources are scaffolding and include placeholder assumptions, such as a CodeCommit repository name.
- The repo has helper scripts for manual cutover, but no end-to-end verified deployment pipeline.
- There is no shared state, data-layer migration flow, or cross-region failover path.
