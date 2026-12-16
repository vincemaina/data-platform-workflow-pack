variable "name" {
  description = "Job folder name (jobs/<name>/)"
  type        = string
  validation {
    condition     = can(regex("^[a-z][a-z0-9_]{0,25}$", var.name))
    error_message = "Job folder names must be lowercase letters/digits/underscores, start with a letter, max 26 chars (service account IDs are capped at 30)."
  }
}

variable "project_id" { type = string }
variable "region" { type = string }
variable "image" { type = string }

variable "description" {
  type    = string
  default = null
}

variable "source_url" {
  description = "Link to the job's code, shown on the Cloud Run job"
  type        = string
}

variable "cpu" { type = string }
variable "memory" { type = string }
variable "timeout" { type = string }
variable "max_retries" { type = number }
variable "env" { type = map(string) }

variable "schedule" {
  description = "Cron expression, or null for no schedule"
  type        = string
  default     = null
}

variable "timezone" { type = string }

variable "write_dataset_ids" {
  description = "BigQuery dataset IDs the job's service account may write to"
  type        = list(string)
}

variable "invoker_service_account_email" {
  description = "Identity Cloud Scheduler uses to start the job"
  type        = string
}
