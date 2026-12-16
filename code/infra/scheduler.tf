# Shared identity that Cloud Scheduler uses to start Cloud Run Jobs.
# Each job grants it run.invoker on that job only.
resource "google_service_account" "scheduler_invoker" {
  account_id   = "scheduler-invoker"
  display_name = "Cloud Scheduler -> Cloud Run Jobs invoker"
  depends_on   = [google_project_service.this]
}
