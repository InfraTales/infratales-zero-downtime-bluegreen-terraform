# InfraTales | Blue/Green Deployments on AWS with Terraform

**Repository Type:** Production Reference Implementation
**Status:** Experimental
**License:** Source-available; see [LICENSE](LICENSE)
**Last verified:** 2026-04-03

This repository contains a Terraform-based blue/green deployment baseline for AWS. It provisions a VPC, an internet-facing ALB with weighted forwarding, separate blue and green EC2 Auto Scaling Groups, a CloudWatch dashboard, one ALB 5xx alarm, and helper scripts for traffic shifts and rollback.

It is intentionally narrower than many blue/green guides. The repo is useful as a public reference for ALB weighting, duplicated application pools, and manual cutover operations. It does not yet provide a complete application delivery system.

## What Is Included

- Terraform modules for networking, ALB, blue and green application pools, monitoring, and example CI/CD resources
- Demo Apache user data for blue and green environments
- Root scripts for prerequisite checks, linting, validation, cleanup, reporting, and unit tests
- Operational helper scripts under [`terraform/scripts/`](terraform/scripts)
- Architecture, security, runbook, troubleshooting, scaling, and limitations docs

## What Is Not Included

- TLS certificates, Route53, WAF, remote state backend, or secrets management
- Application build packaging or image promotion
- Verified automatic rollback wiring from alarms to deployment actions
- Database migrations, shared persistence, or multi-region failover
- A CI-verified integration or Terratest deployment against a live AWS account

## First-Run Verification

Run these commands from the repository root:

```bash
bash scripts/pre-deploy-check.sh
bash scripts/lint.sh
bash scripts/validate.sh
bash scripts/test.sh
```

Verified locally for this review:

- `terraform fmt -check -recursive`
- `terraform init -backend=false`
- `terraform validate`
- `python3 -m unittest discover -s tests/unit`

Not part of the verified path:

- `tests/integration`
- `tests/terratest`

Those paths require additional tooling and, in the Terratest case, a live AWS account.

## Planning And Deployment

The validated Terraform root is [`terraform/`](terraform).

```bash
cd terraform

terraform plan \
  -var='environment=prod' \
  -var='blue_capacity=2' \
  -var='green_capacity=0' \
  -var='traffic_distribution=100'

terraform apply \
  -var='environment=prod' \
  -var='blue_capacity=2' \
  -var='green_capacity=0' \
  -var='traffic_distribution=100'
```

The default configuration sends 100% of traffic to blue. To bring up green capacity and shift traffic, change `green_capacity` and `traffic_distribution`, then apply again.

## Manual Traffic Shift Workflow

After a successful apply:

```bash
cd terraform

LISTENER_ARN=$(terraform output -raw listener_arn)
BLUE_TG_ARN=$(terraform output -raw blue_target_group_arn)
GREEN_TG_ARN=$(terraform output -raw green_target_group_arn)

./scripts/healthcheck.sh "$GREEN_TG_ARN"
./scripts/swap-traffic.sh "$LISTENER_ARN" "$BLUE_TG_ARN" "$GREEN_TG_ARN" 10
./scripts/swap-traffic.sh "$LISTENER_ARN" "$BLUE_TG_ARN" "$GREEN_TG_ARN" 100
```

Rollback uses the same listener and target group ARNs:

```bash
cd terraform
./scripts/rollback.sh "$LISTENER_ARN" "$BLUE_TG_ARN" "$GREEN_TG_ARN"
```

## Documentation

- [Architecture](docs/architecture.md)
- [Cost Notes](docs/cost.md)
- [Security Notes](docs/security.md)
- [Runbook](docs/runbook.md)
- [Troubleshooting](docs/troubleshooting.md)
- [Scaling Strategy](docs/scaling-strategy.md)
- [Failure Modes](docs/failure-modes.md)
- [Observability](docs/observability.md)
- [Limitations And Non-Goals](docs/limitations.md)

## Contributing

See [CONTRIBUTING.md](CONTRIBUTING.md).

## Security

See [SECURITY.md](SECURITY.md).

## License

This repository uses the current InfraTales source-available license. It should not be described as MIT or Apache licensed unless the checked-in license changes.
