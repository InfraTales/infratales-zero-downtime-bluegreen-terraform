# Failure Modes

| Scenario | Current Behavior | What Helps | What Still Fails |
|---|---|---|---|
| Unhealthy green instances | ALB health checks keep traffic on healthy targets only | Keep `traffic_distribution=100` on blue until green is healthy | There is no automatic gate that prevents a bad manual traffic shift |
| Bad release candidate on green | Manual rollback is possible through `terraform/scripts/rollback.sh` | Listener and target group outputs are exposed for rollback commands | CloudWatch alarms do not trigger a verified automated rollback action |
| Single instance loss | ASG replaces instances according to desired capacity | ALB health checks and ASG replacement | Recovery time depends on EC2 boot and Apache startup |
| NAT gateway outage | Private instances lose outbound internet access | None in the current design | Package updates and outbound calls fail until the NAT gateway is restored |
| Region outage | Full service loss | None in this repository | No multi-region recovery path is implemented |
| CodePipeline configuration drift | Apply can succeed but deployment flow may fail later | Manual review of the `cicd` module before use | The placeholder CodeCommit source settings are not environment-ready |
