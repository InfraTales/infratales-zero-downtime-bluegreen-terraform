# Observability

## Provisioned By Terraform

- One CloudWatch dashboard named `BlueGreen-Dashboard`
- One CloudWatch alarm named `High-5xx-Error-Rate`

## What The Dashboard Shows

The current dashboard includes a single ALB request count widget based on `AWS/ApplicationELB`.

## What The Alarm Does

The alarm watches `HTTPCode_Target_5XX_Count` for the ALB. It is useful as a signal that something is wrong with the active target group.

The current implementation does **not** wire the alarm to:

- SNS notifications
- CodeDeploy rollback
- Auto Scaling actions

## Logging Reality

This repository provisions EC2 instances that boot Apache via user data. It does not configure:

- CloudWatch Logs agents
- structured application logs
- trace collection
- custom dashboards beyond the single ALB widget

If you need richer observability, add it as a repo-local extension and document it explicitly.
