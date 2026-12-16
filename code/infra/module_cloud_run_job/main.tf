# One Cloud Run job + everything it needs:
#   runtime service account -> BigQuery write access (only the datasets listed)
#   Cloud Run job
#   optional Cloud Scheduler trigger (+ permission for the invoker to start THIS job)

locals {
  slug = replace(var.name, "_", "-") # Cloud Run / SA IDs don't allow underscores
}

resource "google_service_account" "this" {
  account_id   = "job-${local.slug}"
  display_name = "Runtime SA for jobs/${var.name}"
}

resource "google_bigquery_dataset_iam_member" "write" {
  for_each   = toset(var.write_dataset_ids)
  dataset_id = each.value
  role       = "roles/bigquery.dataEditor"
  member     = "serviceAccount:${google_service_account.this.email}"
}

# Loading/querying = running BigQuery "jobs", which is a project-level permission.
resource "google_project_iam_member" "bq_job_user" {
  count   = length(var.write_dataset_ids) > 0 ? 1 : 0
  project = var.project_id
  role    = "roles/bigquery.jobUser"
  member  = "serviceAccount:${google_service_account.this.email}"
}

resource "google_cloud_run_v2_job" "this" {
  name     = local.slug
  location = var.region

  # Removing the job folder must delete the job (data lives in BigQuery, not here).
  deletion_protection = false

  labels = {
    managed_by = "terraform"
    job        = local.slug
  }

  annotations = merge(
    { source = var.source_url },
    var.description == null ? {} : { description = var.description },
  )

  template {
    task_count = 1

    template {
      service_account = google_service_account.this.email
      max_retries     = var.max_retries
      timeout         = var.timeout

      containers {
        image = var.image

        resources {
          limits = {
            cpu    = var.cpu
            memory = var.memory
          }
        }

        dynamic "env" {
          for_each = var.env
          content {
            name  = env.key
            value = env.value
          }
        }
      }
    }
  }

  depends_on = [
    google_bigquery_dataset_iam_member.write,
    google_project_iam_member.bq_job_user,
  ]
}

resource "google_cloud_run_v2_job_iam_member" "invoker" {
  count    = var.schedule == null ? 0 : 1
  name     = google_cloud_run_v2_job.this.name
  location = google_cloud_run_v2_job.this.location
  role     = "roles/run.invoker"
  member   = "serviceAccount:${var.invoker_service_account_email}"
}

resource "google_cloud_scheduler_job" "this" {
  count       = var.schedule == null ? 0 : 1
  name        = local.slug
  region      = var.region
  description = "Runs Cloud Run job ${local.slug} (jobs/${var.name})"

  schedule  = var.schedule
  time_zone = var.timezone

  attempt_deadline = "60s" # time for the :run API call to be accepted, not the job itself

  retry_config {
    retry_count = 1
  }

  http_target {
    http_method = "POST"
    uri         = "https://run.googleapis.com/v2/projects/${var.project_id}/locations/${var.region}/jobs/${google_cloud_run_v2_job.this.name}:run"

    oauth_token {
      service_account_email = var.invoker_service_account_email
      scope                 = "https://www.googleapis.com/auth/cloud-platform"
    }
  }

  depends_on = [google_cloud_run_v2_job_iam_member.invoker]
}
