# A job is a folder

**Use for:** showing how little a new scheduled job needs.

**The folder**

```text
jobs/
├── bank_holidays/        ← new: one folder = one job
│   ├── main.py           the code (plain Python)
│   ├── requirements.txt  its libraries
│   └── job.yaml          when and how it runs
├── exchange_rates/
├── mock_shop/
├── Dockerfile            shared by every job
└── README.md
```

**jobs/bank_holidays/job.yaml**

```yaml
# Deployment settings for this job. Every key is optional; defaults are in jobs/README.md.
description: UK bank holidays from GOV.UK -> raw.bank_holidays

schedule: "0 6 * * 1" # Mondays 06:00; the list changes a few times a year
timezone: Europe/London

env:
  BQ_TABLE: mv-data-platform-prototype.raw.bank_holidays

bigquery_write_datasets: [raw]
```

**jobs/bank_holidays/requirements.txt**

```text
google-cloud-bigquery==3.47.2
```

Nothing else is needed: no Terraform, no console. Terraform finds every `jobs/*/main.py` and creates the job (see `07-terraform-job-module.md`).
