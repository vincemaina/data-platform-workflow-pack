# CI: plan on a PR, apply on merge

**Use for:** showing the pipeline is a short, readable file, and that CI has no stored keys.

**.github/workflows/terraform.yml (shape, trimmed)**

```yaml
# PR   -> plan as tf-plan (read-only), post the plan as a PR comment
# main -> build changed job images, then apply as tf-apply
#         (GCP only lets main use those identities)
on:
  pull_request:
    paths: ["infra/**", "jobs/**", "dbt/**", "cube/**"]
  push:
    branches: [main]

jobs:
  plan:
    if: github.event_name == 'pull_request'
    permissions:
      id-token: write       # GitHub's short-lived OIDC token is the credential
      pull-requests: write  # post the plan comment
    steps:
      - uses: google-github-actions/auth@v3
        with:
          workload_identity_provider: ${{ env.WIF_PROVIDER }}
          service_account: tf-plan@PROJECT.iam.gserviceaccount.com
      - run: terraform plan -out=tfplan
      - run: <comment the plan on the PR>

  apply:
    if: github.ref == 'refs/heads/main'
    steps:
      - <build and push changed job images>
      - run: terraform apply
```
