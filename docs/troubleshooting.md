# Troubleshooting

| Symptom | Likely Cause | What To Check |
|---|---|---|
| `terraform init` fails | Terraform syntax or module problems | Run `bash scripts/validate.sh` from the repo root |
| ALB target group stays unhealthy | Apache did not start or the health path is wrong | Review EC2 user data logs and confirm `/health` returns success |
| Traffic shift command fails | Wrong listener or target group ARN | Re-read outputs from `terraform output -raw ...` before running the script |
| Rollback script fails | Missing AWS credentials or wrong region | Export `AWS_REGION` and confirm AWS CLI access |
| Green instances never receive traffic | `traffic_distribution` still points fully at blue | Inspect listener weights and the last Terraform apply values |

## Useful Commands

```bash
# Root-level validation
bash scripts/lint.sh
bash scripts/validate.sh

# Terraform outputs
cd terraform
terraform output

# Target group health
./scripts/healthcheck.sh "$GREEN_TG_ARN"
```

## Log Locations On The Instance

- `/var/log/cloud-init-output.log`
- Apache default logs under `/var/log/httpd/`
- SSM agent logs under `/var/log/amazon/ssm/`
