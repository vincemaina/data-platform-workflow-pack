# The flows, step by step

Each flow has stills in `images/flows/<flow>/` (1920×1080, numbered in order) taken from the recordings in `videos/`. The presenter prefers stills over videos so the room can go at its own pace. Each still has a purple step bar at the top showing where you are in the flow.

What's happening behind the scenes is described under each flow, so you can explain it or draw your own version.

## 1. Add a scheduled Python job — `images/flows/python-job/`

The example job loads UK bank holidays from GOV.UK into BigQuery every Monday.

| Still | What it shows |
|---|---|
| 01-add-the-folder | GitHub: the new folder `jobs/bank_holidays/` with three files |
| 02-job-yaml | `job.yaml`: description, schedule (`0 6 * * 1`), timezone, env, which dataset it may write to |
| 03-pr-shows-the-plan | The PR. A bot comment shows the Terraform plan: what will be created |
| 04-merge | Merging the PR (the commit email box is blank on purpose) |
| 05-merged | Merged |
| 06-ci-builds-and-applies | GitHub Actions: build the image, then `terraform apply` |
| 07-scheduled-in-gcp | Google Cloud console: the new Cloud Scheduler trigger |
| 08-first-run | Cloud Run: the job's first run succeeded |

Behind the scenes:
- The folder is the only input. Terraform reads every `jobs/*/job.yaml` and, for each job, creates a service account, gives it permission to write only to its dataset, creates the Cloud Run job and a Cloud Scheduler trigger (shared module: `code/infra/module_cloud_run_job/`, called from `code/infra/jobs.tf`).
- All jobs share one Dockerfile (`code/jobs/Dockerfile`). On merge, CI builds the image and tags it with the commit that last touched the folder, so unchanged jobs aren't rebuilt.
- CI signs in to GCP with Workload Identity Federation (short-lived tokens, no keys): `code/infra/wif.tf`, `code/ci/terraform.yml`.
- Removing a job is the same in reverse: delete the folder, the plan lists what will be destroyed, merge.
- Annotated summary stills of this flow also exist: `images/steps/job-1..6`.

## 2. Ship a new dashboard — `images/flows/dashboard/`

The example adds "Range review", a new product dashboard (`code/dashboards/range-review.yaml`).

| Still | What it shows |
|---|---|
| 01-write-the-yaml, 02-more-yaml | The dashboard file on GitHub: blocks that name metrics, no SQL |
| 03-open-the-pr | The pull request |
| 04-preview-link-comment | A bot comment with a preview link for the changed dashboard |
| 05-preview-on-real-data, 06-preview-scrolled | The preview: the live site showing this branch's version, on real (made-up) data |
| 07-ready-to-merge, 08-merge, 09-merged | Review done, merge |
| 10-live-for-everyone | The live site, no `?ref`: published by the merge |

Behind the scenes:
- The BI site reads dashboards from git through a GitHub App. `?ref=<branch>` makes it read that branch instead of main, which is how the preview works without any build or deploy (`code/ci/dashboard-preview.yml` posts the link).
- Numbers come from the semantic layer (Cube), which queries BigQuery. Dashboards can only use metrics defined there (`code/cube/sales.yml`).
- After merge, the live site picks up main within about 30 seconds.
- Access rules (`access/`) are always read from main, so a branch can't grant itself access.
- A validator runs on every PR and locally; it rejects unknown metrics or broken layouts.

## 3. Edit mode: point, drag, resize — `images/flows/edit-mode/`

Local development mode of the BI site. Changing a dashboard without writing YAML by hand.

| Still | What it shows |
|---|---|
| 01-dashboard | Product performance dashboard |
| 02-edit-mode-on | Edit mode: the dashboard becomes a canvas |
| 03-select-a-block, 04-change-the-measure | Click a KPI, change its measure in a settings panel |
| 05-drag-to-reorder | Drag a block to a new position |
| 06-resize | Pull the right edge to resize a chart |
| 07-written-to-the-yaml | Every change was written to the YAML file, ready for a PR |

## 4. Ask Claude — `images/flows/ask-claude/`

Also local dev. Select a chart and describe the change.

| Still | What it shows |
|---|---|
| 01-dashboard | The dashboard |
| 02-select-a-chart | "Units by month" is selected; the Ask Claude panel opens |
| 03-type-the-request | "Show net sales instead of units, split by tier instead of category" |
| 04-claude-edits-the-yaml | Claude Code runs locally and edits only that dashboard file |
| 05-check-passes | The same validator as CI runs |
| 06-chart-updated | The chart updates straight away. Review with git diff, then open a PR |

The resulting diff is in [infographics/06-a-small-change.png](../infographics/06-a-small-change.png).

## 5. Open in editor — `images/steps/bi-1-open-in-editor.png`

Select a block, click "Open in editor": your editor (Neovim in the picture) opens the dashboard YAML at exactly that block's lines. This is the "you can always do it yourself" path.

## 6. Infrastructure: add and remove a bucket — `images/steps/tf-1..6`

| Still | What it shows |
|---|---|
| tf-1-code | 26 lines of Terraform for a storage bucket (`code/infra/demo_bucket.tf`) |
| tf-2-plan | The PR's plan: 1 to add |
| tf-3-apply | After merge, CI applies it |
| tf-4-live | The bucket in the Google Cloud console |
| tf-5-destroy | A second PR deletes the file: the plan says 1 to destroy |
| tf-6-gone | After merge, it's gone |
