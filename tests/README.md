# Test Scope

## Verified In CI

- Terraform formatting and validation through the root scripts
- Python unit tests under `tests/unit`
- Shell linting for repository scripts

## Not Verified In CI

- `tests/integration`: requires a reachable deployed endpoint
- `tests/terratest`: requires Go dependencies, AWS credentials, and a disposable AWS account

Keep those paths opt-in until they are fully wired and documented.
