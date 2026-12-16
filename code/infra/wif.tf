# Workload Identity Federation: lets GitHub Actions authenticate to GCP with short-lived
# tokens instead of stored service account keys.
#
# Flow: GitHub issues the workflow run a signed OIDC token (claims: repo, branch, event...)
#   -> GCP STS verifies it against this provider -> short-lived federated token
#   -> impersonates tf-plan or tf-apply (see ci_service_accounts.tf).
#
# NOTE: deleted pools/providers are soft-deleted for 30 days and their IDs can't be reused in that time.

resource "google_iam_workload_identity_pool" "github" {
  workload_identity_pool_id = "github"
  display_name              = "GitHub Actions"
  description               = "Identities from GitHub Actions workflows"

  depends_on = [google_project_service.this]
}

resource "google_iam_workload_identity_pool_provider" "github" {
  workload_identity_pool_id          = google_iam_workload_identity_pool.github.workload_identity_pool_id
  workload_identity_pool_provider_id = "github-actions"
  display_name                       = "GitHub Actions OIDC"

  oidc {
    issuer_uri = "https://token.actions.githubusercontent.com"
  }

  # Copy claims from GitHub's token into attributes we can write IAM rules against.
  attribute_mapping = {
    "google.subject"          = "assertion.sub"
    "attribute.repository_id" = "assertion.repository_id"
    "attribute.repository"    = "assertion.repository"
    "attribute.ref"           = "assertion.ref"
    # Combined "repo:branch" so one IAM rule can require BOTH our repo AND main.
    "attribute.repo_ref" = "assertion.repository_id + ':' + assertion.ref"
  }

  # Hard gate: tokens from any other repo/owner are rejected outright, before IAM is even consulted.
  # Passing the gate grants nothing by itself: each service account says which repo (and branch) may use it.
  attribute_condition = "assertion.repository_id in ['${local.github_repository_id}', '${local.bi_site_repository_id}'] && assertion.repository_owner_id == '${local.github_owner_id}'"
}
