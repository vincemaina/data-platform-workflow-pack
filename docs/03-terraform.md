# Terraform: the benefits, in detail

Infographics: [07 benefits](../infographics/07-terraform-benefits.png), [08 history](../infographics/08-terraform-history.png), [09 AI access](../infographics/09-ai-access.png), [10 AI reads text](../infographics/10-ai-reads-text.png), [11 security](../infographics/11-security.png). Code: `code/infra/`.

## The presenter's points

1. **Version control.** Every resource we create has a complete history: what existed in the past, how it was configured, and every change since. `git log -- infra/` is the platform's changelog (25 reviewed changes took this project from empty to a full platform in two days).
2. **Nothing changes silently.** Production changes only by merging. Every change has a commit, ideally a review, a PR description, an author and a time.
3. **AI works through code, not the console.** AI still helps build and maintain infrastructure, but it proposes Terraform in a PR instead of running gcloud commands with someone's credentials. The plan shows the effect before anything happens.
4. **AI (and people) can see the whole picture.** LLMs are text processors. Instead of many gcloud API calls, paginated JSON and permissions on every service, the AI reads the repo: 16 Terraform files, 53 resources, plus jobs, dbt, metrics and dashboards, with history and intent in git.
5. **Security and blast radius.** If nobody needs to change GCP by hand, nobody needs standing admin rights. Only the CI identity can change production, only from main, after review. A compromised account can at most open a PR.

## More benefits worth adding

- **See it before it happens:** the plan on every PR lists exactly what will be created, changed or destroyed.
- **Undo is a revert:** roll back infrastructure the same way as code.
- **Drift detection:** if someone does click-ops in the console, the next plan shows the difference.
- **Reproducible:** rebuild the project, or a second environment (dev, a PR preview), from the same code. Useful for disaster recovery.
- **Consistent by default:** shared modules mean every job gets the same naming, least-privilege permissions and schedule setup.
- **Least privilege is visible:** each job's service account can write only to its own dataset, and you can see that in the code.
- **Docs that can't go stale:** the code is the inventory of what exists.
- **Cost in view:** the budget alert is in code; each PR states the cost of anything new; everything scales to zero when idle.
- **No keys:** CI signs in with Workload Identity Federation (short-lived tokens tied to this repo and branch). There are no service account keys to leak.
- **Policy as code (later):** CI checks can block risky changes (for example a public bucket) before review. The demo bucket already enforces "never public" in code.
- **Onboarding:** a new joiner (or a new agent) reads one repo instead of exploring a console.

## Caveats to be honest about

- Some setup is still one-off and manual (bootstrapping the project, the GitHub App key). It's written down step by step in the prototype's setup log.
- Branch protection (required reviews) is a setting to turn on in the work setup; the prototype has one person, so it's shown as the intended rule.
- Terraform needs some learning; the modules and Claude make the common changes (add a job, add a dataset) a copy-the-pattern exercise.
