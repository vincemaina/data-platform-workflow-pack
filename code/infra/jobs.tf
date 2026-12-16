# "One folder = one job": every jobs/<name>/ containing main.py becomes a Cloud Run job.
# Settings come from the optional jobs/<name>/job.yaml (defaults below; docs in jobs/README.md).
# Deleting a folder removes its job, schedule, SA and permissions on the next apply.

locals {
  job_defaults = {
    description             = null
    schedule                = null
    timezone                = "Europe/London"
    cpu                     = "1"
    memory                  = "512Mi"
    timeout                 = "300s"
    max_retries             = 1
    env                     = {}
    bigquery_write_datasets = []
  }

  job_names = toset([for f in fileset("${path.module}/../jobs", "*/main.py") : dirname(f)])

  jobs = {
    # merge(defaults, <job.yaml if it exists>...). The list-comprehension + "..." form
    # (rather than a ? : conditional) is needed because a parsed YAML object and {}
    # have different types. A malformed job.yaml still fails the plan loudly.
    for name in local.job_names : name => merge(
      local.job_defaults,
      [for f in ["${path.module}/../jobs/${name}/job.yaml"] : yamldecode(file(f)) if fileexists(f)]...
    )
  }

  # Datasets jobs may reference in bigquery_write_datasets. Referencing the resources
  # (not just names) makes Terraform create a dataset before granting access to it, and
  # makes a typo'd dataset name fail the plan.
  bq_datasets = {
    raw      = google_bigquery_dataset.raw
    raw_shop = google_bigquery_dataset.raw_shop
  }

  job_registry = "${google_artifact_registry_repository.jobs.location}-docker.pkg.dev/${local.project_id}/${google_artifact_registry_repository.jobs.repository_id}"
}

module "job" {
  source   = "./modules/cloud_run_job"
  for_each = local.jobs

  name        = each.key
  project_id  = local.project_id
  region      = "europe-west2"
  image       = "${local.job_registry}/${each.key}:${var.job_image_tags[each.key]}"
  description = each.value.description
  source_url  = "https://github.com/vincemaina/mv-data-platform-prototype/tree/main/jobs/${each.key}"

  cpu         = tostring(each.value.cpu)
  memory      = each.value.memory
  timeout     = each.value.timeout
  max_retries = each.value.max_retries
  env         = { for k, v in each.value.env : k => tostring(v) }

  schedule = each.value.schedule
  timezone = each.value.timezone

  write_dataset_ids             = [for d in each.value.bigquery_write_datasets : local.bq_datasets[d].dataset_id]
  invoker_service_account_email = google_service_account.scheduler_invoker.email

  depends_on = [google_project_service.this]
}

# --- Refactor bookkeeping ---
# exchange_rates used to be hard-coded resources (PR #4). These tell Terraform the
# existing objects now live at new addresses, so it MOVES them in state instead of
# destroying and recreating the live job. Safe to delete once applied everywhere.

moved {
  from = google_service_account.job_exchange_rates
  to   = module.job["exchange_rates"].google_service_account.this
}

moved {
  from = google_bigquery_dataset_iam_member.job_exchange_rates_raw
  to   = module.job["exchange_rates"].google_bigquery_dataset_iam_member.write["raw"]
}

moved {
  from = google_project_iam_member.job_exchange_rates_bq_jobuser
  to   = module.job["exchange_rates"].google_project_iam_member.bq_job_user[0]
}

moved {
  from = google_cloud_run_v2_job.exchange_rates
  to   = module.job["exchange_rates"].google_cloud_run_v2_job.this
}

moved {
  from = google_cloud_run_v2_job_iam_member.exchange_rates_invoker
  to   = module.job["exchange_rates"].google_cloud_run_v2_job_iam_member.invoker[0]
}

moved {
  from = google_cloud_scheduler_job.exchange_rates
  to   = module.job["exchange_rates"].google_cloud_scheduler_job.this[0]
}
