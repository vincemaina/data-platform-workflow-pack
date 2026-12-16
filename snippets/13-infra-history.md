# Every resource has a history

**Use for:** the version-control point. Each line is a reviewed PR that changed the platform.

**git log --reverse --format="%ad  %s" --date=short -- infra/**

```text
2026-12-15  Bootstrap: project setup log, README, Terraform skeleton
2026-12-15  Import safety budget into Terraform
2026-12-15  Add Workload Identity Federation, CI service accounts and Terraform workflow
2026-12-15  Grant tf-apply permissions for Cloud Run Jobs; add ci-image-push identity
2026-12-15  Add jobs image registry, build pipeline and exchange_rates job code
2026-12-15  Deploy exchange_rates as a scheduled Cloud Run job
2026-12-15  Make jobs folder-driven: one folder = one Cloud Run job
2026-12-15  dbt foundations: layer datasets, raw_shop, dbt-runner and dbt-ci identities
2026-12-16  Production dbt run: image from dbt/, Cloud Run job + daily schedule
2026-12-16  Enable IAP API; grant tf-apply IAP roles
2026-12-16  IAP spike: hello service behind IAP
2026-12-16  bi-platform: image registry + bi-site CI identity (WIF)
2026-12-16  bi-platform Cloud Run service behind IAP; remove IAP spike
2026-12-16  bi-platform: pin IAP audience; log project-level IAP client
2026-12-16  Cube semantic layer (cheap mode): model, auth, Cloud Run service
2026-12-16  Cube pre-aggregations rebuild when dbt finishes
2026-12-16  Dashboards + access in the monorepo; Cube model for dashboards; enable Secret Manager
2026-12-16  bi-platform: new image (Cube backend) and CUBE_URL
2026-12-16  Secret for bi-platform's GitHub App key (value added by hand); README catch-up
2026-12-16  bi-platform: read dashboards and groups from git via the GitHub App
2026-12-16  bi-platform: image with pie, heatmap, treemap blocks
2026-12-16  tf-apply: roles/storage.admin (for Terraform-managed buckets)
2026-12-16  Demo bucket for the presentation
2026-12-16  Remove the demo bucket
2026-12-16  bi-platform: default to Light with Glass
```

Also useful live: `git log -p -- infra/jobs.tf` (every change to one file) and `git blame` (who changed each line, in which PR).
