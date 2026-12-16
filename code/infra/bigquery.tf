# Raw landing zone: data exactly as ingested. Location EU (see README: data in EU).
# Datasets/tables are DATA, so they live separately from the jobs that write to them:
# deleting a job must never delete its history.

resource "google_bigquery_dataset" "raw" {
  dataset_id  = "raw"
  location    = "EU"
  description = "Raw ingested data, as loaded by jobs/*"

  labels = {
    tables_owned_by = "jobs"
  }

  depends_on = [google_project_service.this]
}

# One raw dataset per source where it holds anything sensitive, so access can be granted per source.
resource "google_bigquery_dataset" "raw_shop" {
  dataset_id  = "raw_shop"
  location    = "EU"
  description = "Mock shop API, loaded by jobs/mock_shop. Made-up data, but customers.email is treated as PII."

  labels = {
    tables_owned_by = "jobs"
    contains_pii    = "true"
  }

  depends_on = [google_project_service.this]
}

# --- dbt layers (tables owned by dbt; see README -> Decisions -> dbt layers) ---

resource "google_bigquery_dataset" "staging" {
  dataset_id  = "staging"
  location    = "EU"
  description = "dbt staging: one clean, typed model per source entity; PII dropped. Written only by the prod dbt run."

  labels = {
    tables_owned_by = "dbt"
  }

  depends_on = [google_project_service.this]
}

resource "google_bigquery_dataset" "marts" {
  dataset_id  = "marts"
  location    = "EU"
  description = "dbt marts: staging models joined for use cases. Read by the semantic layer. Written only by the prod dbt run."

  labels = {
    tables_owned_by = "dbt"
  }

  depends_on = [google_project_service.this]
}

resource "google_bigquery_dataset" "dbt_dev" {
  dataset_id  = "dbt_dev"
  location    = "EU"
  description = "dbt development target: local dbt runs build every layer here, never in staging/marts."

  labels = {
    tables_owned_by = "dbt-dev"
  }

  depends_on = [google_project_service.this]
}

resource "google_bigquery_dataset" "dbt_ci" {
  dataset_id  = "dbt_ci"
  location    = "EU"
  description = "dbt CI target: PR checks build here. Tables expire after a day, so it cleans itself up."

  default_table_expiration_ms = 86400000 # 1 day
  delete_contents_on_destroy  = true     # disposable by design

  labels = {
    tables_owned_by = "dbt-ci"
  }

  depends_on = [google_project_service.this]
}

resource "google_bigquery_table" "exchange_rates" {
  dataset_id  = google_bigquery_dataset.raw.dataset_id
  table_id    = "exchange_rates"
  description = "Daily ECB reference rates (jobs/exchange_rates). One partition per rate_date, replaced on each load."

  # Partition per day: the job replaces just that day's partition (idempotent), and
  # queries filtered by date only scan (and bill) the days they need.
  time_partitioning {
    type  = "DAY"
    field = "rate_date"
  }

  schema = jsonencode([
    { name = "rate_date", type = "DATE", mode = "REQUIRED", description = "ECB reference date" },
    { name = "base", type = "STRING", mode = "REQUIRED", description = "Base currency" },
    { name = "currency", type = "STRING", mode = "REQUIRED", description = "Quote currency" },
    { name = "rate", type = "FLOAT64", mode = "REQUIRED", description = "Units of currency per 1 base" },
    { name = "loaded_at", type = "TIMESTAMP", mode = "REQUIRED", description = "When the job loaded the row (UTC)" },
  ])

  # Default true: Terraform refuses to delete a table holding data. Kept on deliberately.
  deletion_protection = true
}
