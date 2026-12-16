# Data platform workflow pack

**For the Claude building the slides: start here.** This repo is an asset pack for a talk about a data platform where **merging to `main` is the deployment**. It contains screenshots, infographics, real code, and docs that explain what each asset shows and the story the presenter wants to tell. Use the assets directly, or use them as reference to build your own.

Everything shown is a personal prototype on **made-up data** (a fictional outdoor gear shop). No real company data, people or systems appear.

## Diagrams at a glance

All 13 are SVG files in [`diagrams/`](diagrams/) (Mermaid sources in `diagrams/mermaid/`).

### Merge to main

![Merge to main](diagrams/01-merge-to-main.svg)

### Architecture

![Architecture](diagrams/02-architecture.svg)

### Sequence new job

![Sequence new job](diagrams/03-sequence-new-job.svg)

### Sequence dashboard preview

![Sequence dashboard preview](diagrams/04-sequence-dashboard-preview.svg)

### Sequence ask claude

![Sequence ask claude](diagrams/05-sequence-ask-claude.svg)

### State change lifecycle

![State change lifecycle](diagrams/06-state-change-lifecycle.svg)

### Ai access before after

![Ai access before after](diagrams/07-ai-access-before-after.svg)

### Security trust boundaries

![Security trust boundaries](diagrams/08-security-trust-boundaries.svg)

### Sequence preview environment

![Sequence preview environment](diagrams/09-sequence-preview-environment.svg)

### Swimlane agents and humans

![Swimlane agents and humans](diagrams/10-swimlane-agents-and-humans.svg)

### Two layers

![Two layers](diagrams/11-two-layers.svg)

### Lineage one number

![Lineage one number](diagrams/12-lineage-one-number.svg)

### Job yaml to resources

![Job yaml to resources](diagrams/13-job-yaml-to-resources.svg)

## Read these first

| Doc | What it's for |
|---|---|
| [docs/01-story-and-key-messages.md](docs/01-story-and-key-messages.md) | The brief: the messages the presenter wants to land, in their framing, plus a suggested arc |
| [docs/02-flows.md](docs/02-flows.md) | Each flow step by step: which still shows what, and what's happening behind the scenes |
| [docs/03-terraform.md](docs/03-terraform.md) | Terraform benefits in detail (version control, AI through code, security, and more) |
| [docs/04-bi-tool.md](docs/04-bi-tool.md) | The BI site: click-to-YAML, AI-assisted not AI-dependent, the vibe-coded trade-off |
| [docs/05-previews-and-agents.md](docs/05-previews-and-agents.md) | Previews on every PR (what exists, what's proposed) and reviewing AI agents' work |
| [docs/06-facts-and-numbers.md](docs/06-facts-and-numbers.md) | Accurate numbers and wording to avoid |
| [docs/07-more-infographic-ideas.md](docs/07-more-infographic-ideas.md) | Graphics not yet built that you could make |

## Assets

Prefer `diagrams/` (SVG) for flows and `snippets/` (text) for code; the PNGs are there when a finished picture is easier.

| Folder | Contents |
|---|---|
| `diagrams/` | **13 SVG diagrams** (flowcharts, sequence diagrams, a state diagram, swimlane, trust boundaries, lineage, mappings), each with an editable **Mermaid** source. Best for flows. See [diagrams/README.md](diagrams/README.md) |
| `snippets/` | **14 text code snippets** in markdown, short and real, each with a note on what it's good for: job folder, job code, every dashboard block type, a whole dashboard, a small diff, Terraform + plan output, the job module, the same job done by hand with gcloud (for contrast), CI, keyless sign-in, the preview comment, a metric definition, infra history, Ask Claude. See [snippets/README.md](snippets/README.md) |
| `infographics/` | 15 slide-style PNG summaries (1920×1080, HTML sources in `src/`): the workflow, architecture, behind-the-scenes of a job and a dashboard, vibe-coded vs reviewed, a small diff, Terraform benefits/history, AI access, security, three ways to edit, PR preview environments, agents and humans, PR sizes. HTML sources in `infographics/src/` |
| `images/flows/` | Step-by-step stills of four flows: `python-job/` (8), `dashboard/` (10), `edit-mode/` (7), `ask-claude/` (6) |
| `images/steps/` | Annotated summary stills: Terraform add/remove a bucket (`tf-*`), Python job (`job-*`), open in editor |
| `images/repo/` | Repo structure: whole monorepo, a job folder with its files open, dashboards folder, infra folder |
| `images/code/` | Code as pictures (a `job.yaml`, a whole dashboard YAML, a Terraform bucket). Prefer `snippets/` for text |
| `images/gallery/` | One card per chart type, rendered chart beside its YAML (11 types) |
| `images/dashboards/` | Six full dashboards |
| `code/` | The full real source files the snippets come from: job folder, dashboards, Terraform (incl. the job module and WIF), CI workflows, a Cube metric file |
| `videos/` | The original screen recordings (MP4, no audio). The presenter prefers the stills; use these only if a moving demo is wanted |
| `slideshow.html` | A rough deck made while building the assets, for reference only. Not the presentation |

## Infographics index

| File | Message |
|---|---|
| 01-merge-to-main | The five-step workflow; every change leaves a trail |
| 02-architecture | Repo folders → what they become in GCP; the data path |
| 03-job-behind-the-scenes | A folder becomes a scheduled job: plan on PR, build + apply on merge |
| 04-dashboard-behind-the-scenes | A dashboard is a file; a PR is its preview |
| 05-two-layers | Vibe-code the platform, review what matters |
| 06-a-small-change | A 5-line YAML diff with the chart before and after |
| 07-terraform-benefits | 12 benefits of infrastructure as code |
| 08-terraform-history | `git log -- infra/`: every resource has a history |
| 09-ai-access | AI changes infra through code and review, not credentials |
| 10-ai-reads-text | LLMs read text: the repo vs dozens of gcloud calls |
| 11-security | Fewer people with access; a compromised account can only open a PR |
| 12-three-ways-to-edit | Edit mode, open in editor, Ask Claude: one YAML result |
| 13-preview-environments | Proposal: whole-pipeline preview per PR, cleaned up on merge |
| 14-agents-and-humans | Agents write changes, humans spec and review |
| 15-pr-sizes | Real PR sizes: most are one file and under 100 lines |

## Privacy

Account details in the screenshots are replaced with a placeholder ("Alex Morgan", "Trading lead"). The prototype's GitHub username, profile photo and Google Cloud project ID are visible in some GitHub and console screenshots.
