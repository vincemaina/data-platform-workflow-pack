# The same job, by hand (for contrast)

**Use for:** the "before" side of a before/after: what creating this job looks like without Terraform. **Illustrative**: these commands were not run; they are the gcloud equivalent of what the plan above creates. Every one of these needs someone with admin rights, and leaves no record of why.

```bash
gcloud iam service-accounts create job-bank-holidays --display-name="bank_holidays job"

bq add-iam-policy-binding \
  --member=serviceAccount:job-bank-holidays@PROJECT.iam.gserviceaccount.com \
  --role=roles/bigquery.dataEditor PROJECT:raw

gcloud projects add-iam-policy-binding PROJECT \
  --member=serviceAccount:job-bank-holidays@PROJECT.iam.gserviceaccount.com \
  --role=roles/bigquery.jobUser

gcloud builds submit jobs/bank_holidays --tag=europe-west2-docker.pkg.dev/PROJECT/jobs/bank_holidays:v1

gcloud run jobs create bank-holidays --region=europe-west2 \
  --image=europe-west2-docker.pkg.dev/PROJECT/jobs/bank_holidays:v1 \
  --service-account=job-bank-holidays@PROJECT.iam.gserviceaccount.com \
  --set-env-vars=BQ_TABLE=PROJECT.raw.bank_holidays --task-timeout=300s --max-retries=1

gcloud run jobs add-iam-policy-binding bank-holidays --region=europe-west2 \
  --member=serviceAccount:scheduler-invoker@PROJECT.iam.gserviceaccount.com --role=roles/run.invoker

gcloud scheduler jobs create http bank-holidays --location=europe-west2 \
  --schedule="0 6 * * 1" --time-zone=Europe/London --http-method=POST \
  --uri=https://run.googleapis.com/v2/projects/PROJECT/locations/europe-west2/jobs/bank-holidays:run \
  --oauth-service-account-email=scheduler-invoker@PROJECT.iam.gserviceaccount.com
```

Versus: add a folder with three files and open a PR (`01-job-folder.md`).
