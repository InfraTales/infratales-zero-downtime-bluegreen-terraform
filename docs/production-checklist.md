# Production Readiness Checklist

Use this checklist before describing the repository as anything stronger than `Experimental`.

## First-Run Verification

- [ ] `bash scripts/pre-deploy-check.sh`
- [ ] `bash scripts/lint.sh`
- [ ] `bash scripts/validate.sh`
- [ ] `bash scripts/test.sh`
- [ ] Terraform plan reviewed with the exact variables intended for deployment

## Infrastructure Review

- [ ] Target group health check path matches the deployed application
- [ ] Listener weights reflect the intended cutover state
- [ ] `blue_capacity` and `green_capacity` match the deployment plan
- [ ] The CodePipeline and CodeDeploy resources have been reviewed or disabled for the target environment
- [ ] A remote state backend has been added if the stack will be shared across operators

## Security Review

- [ ] Public exposure on ALB port 80 is intentional
- [ ] No SSH access has been added outside the repo review process
- [ ] Instance profile permissions still match the deployed application needs
- [ ] Secrets are supplied outside Terraform code and user data

## Operational Review

- [ ] Traffic-shift commands in [`docs/runbook.md`](runbook.md) have been rehearsed in a non-production account
- [ ] Rollback inputs can be resolved from Terraform outputs
- [ ] Alert routing has been added if the 5xx alarm should wake humans
- [ ] Cost drivers have been reviewed for the intended runtime window

## Public Release Review

- [ ] README matches the current repository contents
- [ ] License text, badge language, and contribution docs agree
- [ ] Limitations and non-goals are still accurate
- [ ] No docs describe resources or automation that the code does not provision
