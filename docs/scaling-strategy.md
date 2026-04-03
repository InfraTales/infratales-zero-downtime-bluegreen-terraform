# Scaling Strategy

The current repo provisions Auto Scaling Groups, but it does **not** configure metric-based target tracking or scheduled scaling policies.

## What The Code Does Today

- `blue_capacity` sets the blue desired and minimum capacity
- `green_capacity` sets the green desired and minimum capacity
- each Auto Scaling Group sets `max_size = desired_capacity + 2`

That means scaling in this repository is capacity-driven by Terraform variables, not by runtime metrics.

## Operator Workflow

- Increase `green_capacity` before a green deployment or cutover rehearsal
- Keep `traffic_distribution=100` until the green target group is healthy
- Reduce `blue_capacity` only after the cutover is complete and verified

## If You Need Real Elasticity

Add and document:

- target tracking or step scaling policies
- a policy for blue versus green warm capacity
- alarm thresholds tied to user-visible behavior
- cost limits for keeping both environments live
