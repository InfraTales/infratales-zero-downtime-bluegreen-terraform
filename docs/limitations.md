# Limitations And Non-Goals

## Current Limitations

- HTTP only: the ALB listener is configured on port 80 and the repo does not provision TLS termination
- Single-region only: no disaster recovery or cross-region replication is present
- Manual traffic shifts: cutover and rollback are operator-driven workflows
- No remote state backend: collaborative use requires additional state configuration outside this repo
- Minimal observability: one ALB request-count dashboard widget and one 5xx alarm are provisioned

## Explicit Non-Goals

- Building or packaging an application artifact
- Running database migrations or handling data consistency across blue and green
- Providing a fully managed CI/CD pipeline for production software delivery
- Proving specific throughput, latency, or uptime characteristics
- Claiming compliance, security certification, or production use without separate evidence
