# Infrastructure: a file, then a plan

**Use for:** the Terraform section: the code a person writes, and what the PR shows before anything happens. Stills: `images/steps/tf-1..6`.

**infra/demo_bucket.tf (the whole PR #32)**

```hcl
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
```

**The bot comment on the PR**

```markdown
### Terraform plan — 📝 Changes to apply on merge

`Plan: 1 to add, 0 to change, 0 to destroy.`

- 🟢 `google_storage_bucket.demo` will be created
```

**Deleting the file (PR #36): the comment**

```markdown
### Terraform plan — 📝 Changes to apply on merge

`Plan: 0 to add, 0 to change, 1 to destroy.`

- 🔴 `google_storage_bucket.demo` will be destroyed
```
