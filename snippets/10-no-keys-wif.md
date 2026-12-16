# No keys: how CI signs in

**Use for:** the security section. CI proves who it is with a short-lived token from GitHub; GCP only accepts tokens from this repo, and only `main` can apply.

**infra/wif.tf (excerpt)**

```hcl
# Workload Identity Federation: lets GitHub Actions authenticate to GCP with short-lived
# tokens instead of stored service account keys.
#
# Flow: GitHub issues the workflow run a signed OIDC token (claims: repo, branch, event...)
#   -> GCP verifies it against this provider -> short-lived federated token
#   -> impersonates tf-plan or tf-apply.

resource "google_iam_workload_identity_pool_provider" "github" {
  oidc {
    issuer_uri = "https://token.actions.githubusercontent.com"
  }

  # Combined "repo:branch" so one IAM rule can require BOTH our repo AND main.
  attribute_mapping = {
    "google.subject"     = "assertion.sub"
    "attribute.repo_ref" = "assertion.repository_id + ':' + assertion.ref"
  }

  # Hard gate: tokens from any other repo/owner are rejected outright.
  attribute_condition = "assertion.repository_id in [...] && assertion.repository_owner_id == '...'"
}
```
