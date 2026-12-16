# A bucket for the presentation demo: add this file, merge, and the bucket exists.
# Delete this file, merge, and the bucket is gone.

resource "google_storage_bucket" "demo" {
  name     = "mv-data-platform-prototype-demo-bucket"
  location = "EU"

  uniform_bucket_level_access = true       # access via IAM only, no per-file permissions
  public_access_prevention    = "enforced" # can never be made public

  # Files are deleted after a day, so nothing builds up (and it costs nothing).
  lifecycle_rule {
    condition {
      age = 1
    }
    action {
      type = "Delete"
    }
  }

  force_destroy = true # a demo: removing the code removes the bucket even if it holds files

  labels = {
    purpose = "demo"
  }
}