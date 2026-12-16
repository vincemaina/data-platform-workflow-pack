# Diagrams

Vector diagrams (SVG) for flows, sequences, states and architecture. Each one has:

- **`<name>.svg`**: ready to use. Scales to any size, works in Google Slides (Insert → Image), PowerPoint and Keynote. Plain SVG with real text (no embedded HTML), white background, fonts fall back to Helvetica/Arial.
- **`mermaid/<name>.mmd`**: the same diagram as Mermaid text. Edit it, restyle it, or paste it into any Mermaid renderer (GitHub renders the blocks below directly).

Style: blue = automatic/CI, amber = human step, violet = Google Cloud / the BI site, green = good outcome, red = rejected or risky.

## 01-merge-to-main

**Flowchart.** The core workflow: write → PR (automatic checks) → review → merge → CI deploys → live, with the changes-requested and revert loops.

![01-merge-to-main](01-merge-to-main.svg)

<details><summary>Mermaid source</summary>

```mermaid
flowchart LR
  W[Write<br/>person or AI agent] --> PR[Open a PR]
  subgraph Auto[Automatic, on every PR]
    P[Terraform plan]
    D[dbt build + tests]
    V[Dashboard preview link]
    C[Validator]
  end
  PR --> Auto --> R{Human review}
  R -- changes requested --> W
  R -- approved --> M[Merge to main] --> CI[CI deploys<br/>build + apply, no keys] --> L[Live<br/>exactly as previewed]
  L -. undo = revert, same path .-> W
```

</details>

## 02-architecture

**Component diagram.** Repo folders → what they become in Google Cloud, and how data and requests flow between them.

![02-architecture](02-architecture.svg)

<details><summary>Mermaid source</summary>

```mermaid
flowchart LR
  subgraph Repo[The repo]
    infra[infra/ Terraform]
    jobs[jobs/ Python]
    dbt[dbt/ SQL]
    cube[cube/ metrics YAML]
    dash[dashboards/ YAML]
    access[access/ groups]
  end
  subgraph GCP[Google Cloud]
    RJ[Cloud Run jobs + Scheduler]
    BQ[(BigQuery<br/>raw → staging → marts)]
    DBTJ[dbt Cloud Run job]
    CUBE[Cube semantic layer]
    IRIS[Iris BI site<br/>behind Google sign-in]
  end
  infra -. terraform apply .-> GCP
  jobs -- image per job --> RJ -- load raw --> BQ
  dbt -- models --> DBTJ -- build --> BQ
  cube -- metrics --> CUBE -- queries --> BQ
  dash -- read from git --> IRIS
  access -- who sees what --> IRIS
  IRIS --> CUBE
```

</details>

## 03-sequence-new-job

**Sequence diagram.** Adding a scheduled Python job, from push to first scheduled run.

![03-sequence-new-job](03-sequence-new-job.svg)

<details><summary>Mermaid source</summary>

```mermaid
sequenceDiagram
  actor Dev as Author (person or agent)
  participant GH as GitHub
  participant CI as CI (GitHub Actions)
  actor Rev as Reviewer
  participant TF as Terraform
  participant GCP as Google Cloud
  Dev->>GH: push jobs/bank_holidays/ (main.py, requirements.txt, job.yaml), open PR
  GH->>CI: PR opened
  CI->>TF: terraform plan (read-only identity)
  TF-->>CI: 6 to add
  CI-->>GH: comment the plan on the PR
  Rev->>GH: read code + plan, approve
  Note over GH: merge to main
  GH->>CI: push to main
  CI->>GCP: build image (tag = folder commit), push to Artifact Registry
  CI->>TF: terraform apply (main-only identity, short-lived token)
  TF->>GCP: service account, write access to raw only, Cloud Run job, schedule
  Note over TF,GCP: Mondays 06:00: Scheduler runs the job, loads raw.bank_holidays
```

</details>

## 04-sequence-dashboard-preview

**Sequence diagram.** A new dashboard: preview link on the PR, real data, publish on merge.

![04-sequence-dashboard-preview](04-sequence-dashboard-preview.svg)

<details><summary>Mermaid source</summary>

```mermaid
sequenceDiagram
  actor Dev as Author
  participant GH as GitHub
  participant CI as CI
  actor Rev as Reviewer
  participant Iris as Iris BI site
  participant Cube as Cube (metrics)
  participant BQ as BigQuery
  Dev->>GH: push dashboards/product/range-review.yaml, open PR
  GH->>CI: PR opened
  CI-->>GH: comment preview link (?ref=branch), validator passes
  Rev->>Iris: open preview link
  Iris->>GH: read YAML from the branch (GitHub App)
  Iris->>Cube: ask for the named metrics
  Cube->>BQ: query marts
  Iris-->>Rev: the real dashboard on real data
  Rev->>GH: approve
  Note over GH: merge to main
  Iris->>GH: re-read main (within ~30 s)
  Note over Iris,BQ: Live for everyone. Access is always read from main.
```

</details>

## 05-sequence-ask-claude

**Sequence diagram.** Ask Claude in the BI site: one file edited, the CI check runs, an ordinary diff results.

![05-sequence-ask-claude](05-sequence-ask-claude.svg)

<details><summary>Mermaid source</summary>

```mermaid
sequenceDiagram
  actor U as You
  participant Iris as Iris (local dev)
  participant CC as Claude Code (local)
  participant F as dashboard YAML
  participant Chk as Validator (same as CI)
  U->>Iris: select "Units by month"
  U->>Iris: "Show net sales instead of units, split by tier"
  Iris->>CC: request + file + the block's exact lines
  CC->>F: edit only this file
  CC->>Chk: run the check
  Chk-->>CC: pass
  Iris->>F: reload
  Iris-->>U: chart updates
  Note over U,Chk: Then git diff, PR, preview, review, merge. Without Claude, "Open in editor" jumps to the same lines.
```

</details>

## 06-state-change-lifecycle

**State diagram.** The states every change moves through; production changes in exactly one transition.

![06-state-change-lifecycle](06-state-change-lifecycle.svg)

<details><summary>Mermaid source</summary>

```mermaid
stateDiagram-v2
  [*] --> Branch
  Branch --> PROpen: open PR
  PROpen --> InReview: checks pass (plan, tests, preview)
  InReview --> PROpen: push fixes
  InReview --> Closed: reject
  InReview --> Merged: approve
  Merged --> Deployed: CI applies
  Deployed --> Reverted: undo (new PR)
  Deployed --> [*]
  Closed --> [*]
```

</details>

## 07-ai-access-before-after

**Before/after flow.** AI using gcloud with your login vs AI proposing changes through PRs.

![07-ai-access-before-after](07-ai-access-before-after.svg)

<details><summary>Mermaid source</summary>

```mermaid
flowchart LR
  subgraph Before[Before: AI uses the cloud directly]
    A1[Claude] -- runs commands --> G1[gcloud CLI<br/>with your login] -- API calls --> C1[Google Cloud<br/>changed immediately]
  end
  subgraph After[After: AI works through code and review]
    A2[Claude edits files] --> P[Pull request] --> PL[Plan + preview] --> H{Human review} -- approve --> CI[CI, short-lived identity] --> C2[Google Cloud<br/>changed as planned]
  end
```

</details>

## 08-security-trust-boundaries

**Trust-boundary diagram.** People, GitHub, Google Cloud: who can propose, who approves, what can apply.

![08-security-trust-boundaries](08-security-trust-boundaries.svg)

<details><summary>Mermaid source</summary>

```mermaid
flowchart LR
  subgraph People
    DP[Data people]
    AG[AI agents]
    BAD[Compromised account]
  end
  subgraph GitHub
    PR[Pull request<br/>plan + preview]
    BP{Branch protection<br/>PR + approval}
    GA[GitHub Actions]
  end
  subgraph GCP[Google Cloud]
    WIF[Workload Identity Federation<br/>this repo only, no keys]
    PLAN[tf-plan: read-only]
    APPLY[tf-apply: main only]
    RES[(Resources)]
  end
  DP --> PR
  AG --> PR
  BAD -. at most .-> PR
  PR --> BP -- approved + merged --> GA -- short-lived token --> WIF
  WIF --> PLAN
  WIF --> APPLY --> RES
  BAD -. no standing admin .-x RES
```

</details>

## 09-sequence-preview-environment

**Sequence diagram (proposal).** A short-lived environment for the whole pipeline per PR, deleted on merge.

![09-sequence-preview-environment](09-sequence-preview-environment.svg)

<details><summary>Mermaid source</summary>

```mermaid
sequenceDiagram
  actor Dev as Author (person or agent)
  participant CI
  participant Env as PR environment (dataset pr_123)
  actor Rev as Reviewer
  participant Prod as Production
  Dev->>CI: open PR (dbt model + metric + dashboard)
  CI->>Env: dbt build into pr_123 from the same raw data
  CI->>Env: point metrics + preview link at pr_123
  CI-->>Rev: comment one link
  Rev->>Env: see the real end result
  Rev->>CI: approve
  Note over CI: merge
  CI->>Prod: run the same code on main
  CI->>Env: delete pr_123
  Note over Env,Prod: Production matches the preview 1:1. Idle cost about zero.
```

</details>

## 10-swimlane-agents-and-humans

**Swimlane.** Humans spec and review, agents write, CI shows the effect and deploys.

![10-swimlane-agents-and-humans](10-swimlane-agents-and-humans.svg)

<details><summary>Mermaid source</summary>

```mermaid
flowchart LR
  subgraph Human
    S[Write the spec]
    R{Review: small diff + preview}
  end
  subgraph Agent[AI agent]
    C[Make the change, open a PR]
  end
  subgraph CI
    E[Plan, tests, live preview]
    D[Deploy exactly as previewed]
  end
  S --> C --> E --> R
  R -- approve --> D
  R -. request changes .-> C
```

</details>

## 11-two-layers

**Component diagram.** The vibe-coded BI app vs the reviewed content it reads.

![11-two-layers](11-two-layers.svg)

<details><summary>Mermaid source</summary>

```mermaid
flowchart LR
  subgraph Vibe[Built fast with AI]
    APP[Iris BI site app<br/>~6k lines JS, judged by testing and use]
  end
  subgraph Reviewed[Reviewed line by line]
    D[Dashboards YAML]
    M[Metrics: Cube]
    S[Models: dbt SQL + tests]
    T[Infrastructure: Terraform]
    A[Access groups]
  end
  APP -- reads --> D
  APP -- queries --> M
  APP -- checks --> A
  M --> S
```

</details>

## 12-lineage-one-number

**Lineage.** One dashboard number traced back to its source, every hop a file in the repo.

![12-lineage-one-number](12-lineage-one-number.svg)

<details><summary>Mermaid source</summary>

```mermaid
flowchart LR
  SRC[Shop orders, made-up] --> JOB[jobs/mock_shop] --> RAW[(raw_shop.order_lines)] --> STG[stg_shop__order_lines] --> FCT[fct_order_lines] --> MET[Cube metric: net_sales] --> BLK[Dashboard block: Net sales by month]
```

</details>

## 13-job-yaml-to-resources

**Mapping.** Each key in job.yaml → the Google Cloud resource it configures.

![13-job-yaml-to-resources](13-job-yaml-to-resources.svg)

<details><summary>Mermaid source</summary>

```mermaid
flowchart LR
  subgraph Y[jobs/bank_holidays/job.yaml]
    d[description]
    s[schedule + timezone]
    e[env]
    w[bigquery_write_datasets: raw]
    n[folder name]
  end
  d --> RJ[Cloud Run job]
  e --> RJ
  s --> SCH[Cloud Scheduler trigger]
  w --> IAM[Write permission on raw only]
  n --> SA[Service account job-bank-holidays]
  n --> IMG[Container image built by CI]
  IMG --> RJ
```

</details>

