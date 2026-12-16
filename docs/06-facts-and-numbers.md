# Facts and numbers (for accuracy)

All from the prototype at the time the pack was made (December 2026).

## Platform

- Google Cloud, region europe-west2 (London), BigQuery data in the EU.
- Everything scales to zero when idle. A budget alert is set at £10/month.
- Components: Python jobs on Cloud Run (scheduled by Cloud Scheduler), BigQuery, dbt (Cloud Run job, daily), Cube semantic layer (Cloud Run service), Iris BI site (Cloud Run, behind Google sign-in via IAP).
- CI: GitHub Actions. `terraform.yml` (plan on PR, build + apply on merge), `dbt.yml` (build into a CI dataset on PR), `dashboard-preview.yml` (preview links on PR).
- Auth from CI to GCP: Workload Identity Federation. No service account keys exist.

## Sizes

| Thing | Size |
|---|---|
| Terraform | 16 files, ~1,050 lines, 53 resources |
| Changes to `infra/` | 25 commits, each a reviewed PR |
| Merged PRs in the repo | 40 |
| Dashboards | 7 dashboards, 613 lines of YAML in total (50–200 each) |
| A new dashboard PR (#40) | 1 file, +67 lines |
| A new scheduled job PR (#38) | 5 files, +108 lines |
| Add a bucket (#32) / remove it (#36) | +42 / +10 −27 |
| Rename a column through every layer (#39) | 11 files, +56 −31 |
| BI site (Iris) app code | ~6k lines of JavaScript, mostly written by Claude |

## Wording to avoid

- Don't say this is in production or uses company data. It's a prototype on made-up data.
- "Per-PR preview of the whole pipeline" is a proposal; per-PR dashboard previews, dbt CI builds and Terraform plans exist today.
- Branch protection with required approvals is the intended rule for the work setup.
