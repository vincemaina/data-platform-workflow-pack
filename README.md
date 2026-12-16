# Data platform workflow pack

Slides, videos and images for a talk about a data platform where **merging to `main` is the deployment**: infrastructure (Terraform), scheduled Python jobs, dbt, a semantic layer and dashboards-as-YAML all live in one repo, every pull request shows a plan or a live preview, and CI applies the change on merge.

Everything shown is a personal prototype on **made-up data** (a fictional outdoor gear shop: jackets, boots, backpacks and tents). No real company data, people or systems appear anywhere.

## Quick start

Open `slideshow.html` in a browser (keep the folder structure). Use ← → or space to move, F for fullscreen, and click a video to pause it. All media are 1920×1080.

## What's in here

### Videos (`videos/`, MP4, H.264, no audio)

| File | Length | Shows |
|---|---|---|
| `python-job-flow.mp4` | 38s | Add a job as a folder → PR shows the Terraform plan → merge → CI builds and deploys → scheduled in Cloud Scheduler → first run succeeds |
| `dashboard-flow.mp4` | 51s | Write a dashboard YAML → PR gets a preview link → check it on real data → merge → live for everyone |
| `bi-edit-mode.mp4` | 24s | Local edit mode: retitle a KPI, drag to reorder, resize a chart; every change is written to the YAML |
| `bi-ask-claude.mp4` | 31s | Select a chart and ask Claude ("show net sales instead of units, split by tier"); it edits the YAML and the chart updates |

### Images (`images/`, PNG)

| Folder | Contents |
|---|---|
| `gallery/` | One card per block type, the rendered chart beside the YAML that produces it: KPI, line, bar, stacked bar, pie, heatmap, treemap, table, text with live numbers, custom HTML block, statement (P&L) table |
| `dashboards/` | Six full dashboards: weekly trading, sales mix, daily trading, product performance, basket health, store operations |
| `repo/` | Repo structure: the whole monorepo, a job folder (`main.py` + `requirements.txt` + `job.yaml`), the dashboards folder, the infra folder |
| `code/` | Code slides: a `job.yaml`, a whole dashboard YAML, a Terraform storage bucket |
| `steps/` | Annotated stills: the Terraform add/remove steps (`tf-*`), the Python job steps (`job-*`), and Open in editor (`bi-1-open-in-editor.png`) |

## The slideshow, in order

1. Title: merge to main is the deployment
2. One repo for everything (`repo/01`)
3. Infrastructure: add a file, merge, it exists; delete it, it's gone (`steps/tf-*`)
4. A bucket as code (`code/03`), the infra folder (`repo/04`)
5. A job is a folder (`repo/02`), its `job.yaml` (`code/01`), then the Python job video
6. A dashboard is a YAML file (`repo/03`), a whole dashboard (`code/02`), then the dashboard video
7. Editing dashboards locally: edit mode video, Ask Claude video, Open in editor still
8. What we get
9. Appendix: every chart type with its YAML (`gallery/`), and whole dashboards (`dashboards/`)

## Using the assets elsewhere

Every image and video stands alone, so you can drop them straight into Google Slides, PowerPoint or Keynote. The gallery, repo and code images have their titles built in. The videos have a step bar across the top showing where you are in the flow.
