# Runbook

## Preconditions

- The stack has been applied successfully from [`terraform/`](../terraform)
- You can run the AWS CLI against the target account and region
- You know whether the active environment is blue or green before starting a cutover

## Resolve The Current Outputs

Run these commands from the Terraform root:

```bash
cd terraform

LISTENER_ARN=$(terraform output -raw listener_arn)
BLUE_TG_ARN=$(terraform output -raw blue_target_group_arn)
GREEN_TG_ARN=$(terraform output -raw green_target_group_arn)
```

## Bring Up Green Capacity

```bash
terraform apply \
  -var='green_capacity=2' \
  -var='traffic_distribution=100'
```

This keeps all traffic on blue while green instances come online.

## Verify Green Health

```bash
./scripts/healthcheck.sh "$GREEN_TG_ARN"
```

If the target group is not healthy, stop here and inspect the EC2 bootstrap path before shifting traffic.

## Shift Traffic Gradually

```bash
./scripts/swap-traffic.sh "$LISTENER_ARN" "$BLUE_TG_ARN" "$GREEN_TG_ARN" 10
./scripts/swap-traffic.sh "$LISTENER_ARN" "$BLUE_TG_ARN" "$GREEN_TG_ARN" 50
./scripts/swap-traffic.sh "$LISTENER_ARN" "$BLUE_TG_ARN" "$GREEN_TG_ARN" 100
```

After each step, review:

- target group health
- ALB request count and 5xx metrics
- instance-level application behavior

## Roll Back

```bash
./scripts/rollback.sh "$LISTENER_ARN" "$BLUE_TG_ARN" "$GREEN_TG_ARN"
```

Rollback is a manual operation in the current repository. The CloudWatch alarm does not execute this action automatically.

## Scale Blue Down After A Successful Cutover

```bash
terraform apply \
  -var='blue_capacity=0' \
  -var='green_capacity=2' \
  -var='traffic_distribution=0'
```

Adjust the final capacities to match the environment you intend to keep warm.
