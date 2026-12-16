# How a folder becomes a job (behind the scenes)

**Use for:** explaining the mechanism, for a technical audience. One Terraform block creates a job for every folder.

**infra/jobs.tf (excerpt)**

```hcl
# "One folder = one job": every jobs/<name>/ containing main.py becomes a Cloud Run job.
# Deleting a folder removes its job, schedule, SA and permissions on the next apply.

locals {
  job_names = toset([for f in fileset("${path.module}/../jobs", "*/main.py") : dirname(f)])
  jobs      = { for name in local.job_names : name => merge(local.job_defaults, <job.yaml>) }
}

module "job" {
  source   = "./modules/cloud_run_job"
  for_each = local.jobs

  name     = each.key
  image    = "${local.job_registry}/${each.key}:${var.job_image_tags[each.key]}"
  schedule = each.value.schedule
  timezone = each.value.timezone
  env      = each.value.env

  write_dataset_ids = [for d in each.value.bigquery_write_datasets : local.bq_datasets[d].dataset_id]
}
```

**What the PR for the new job showed (PR #38)**

```markdown
### Terraform plan — 📝 Changes to apply on merge

`Plan: 6 to add, 0 to change, 0 to destroy.`

- 🟢 `module.job["bank_holidays"].google_service_account.this` will be created
- 🟢 `module.job["bank_holidays"].google_bigquery_dataset_iam_member.write["raw"]` will be created
- 🟢 `module.job["bank_holidays"].google_project_iam_member.bq_job_user[0]` will be created
- 🟢 `module.job["bank_holidays"].google_cloud_run_v2_job.this` will be created
- 🟢 `module.job["bank_holidays"].google_cloud_run_v2_job_iam_member.invoker[0]` will be created
- 🟢 `module.job["bank_holidays"].google_cloud_scheduler_job.this[0]` will be created
```

In words: a service account just for this job, permission to write only to `raw`, permission to run BigQuery jobs, the Cloud Run job, permission for the scheduler to start it, and the schedule.
