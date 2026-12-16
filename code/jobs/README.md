# Jobs

Each folder here is one scheduled (or manually run) Python job on Cloud Run.
**Adding a job means adding a folder. Deleting the folder deletes the job** (its Cloud Run
job, schedule, service account and permissions) on the next merge to `main`. Data in
BigQuery is never deleted along with it.

## Minimum job

```
jobs/my_job/
  main.py            # required: entry point, run as `python main.py`
  requirements.txt   # optional: pip dependencies
  job.yaml           # optional: schedule, resources, env, permissions (below)
  README.md          # optional: docs; also packaged into the image
```

- **Folder name:** lowercase letters, digits and underscores, starting with a letter, at most 26 characters. It becomes:
  - Cloud Run job `my-job`
  - service account `job-my-job`
  - image `jobs/my_job`
- **Image:** built from the shared [`Dockerfile`](Dockerfile) (python:3.13-slim). A job can provide its own `Dockerfile` instead if it needs to.
- **Deployment:** a job is rebuilt and redeployed only when something in its folder, or the shared Dockerfile, changes.

## job.yaml

| Key | Default | Meaning |
|---|---|---|
| `description` | none | Shown on the Cloud Run job (annotation) |
| `schedule` | none, so **no schedule** (run manually or from an orchestrator) | Cron expression |
| `timezone` | `Europe/London` | For `schedule` |
| `cpu` | `"1"` | vCPU |
| `memory` | `512Mi` | Memory limit |
| `timeout` | `300s` | Max run time per attempt |
| `max_retries` | `1` | Retries per failed run |
| `env` | `{}` | Environment variables (not for secrets) |
| `bigquery_write_datasets` | `[]` | Datasets the job may write to. They must already exist in `infra/bigquery.tf`, because **Terraform owns all datasets** |

## Run locally

```bash
cd jobs/my_job
pip install -r requirements.txt
python main.py        # uses your ADC credentials (gcloud auth application-default login)
```

Run the deployed job now, outside its schedule:
```bash
gcloud run jobs execute my-job --region=europe-west2 --wait
```
