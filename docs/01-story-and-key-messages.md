# The story and the key messages

This file captures what the presenter wants the talk to say, in their own framing. Use it as the brief when choosing assets and writing slides. The other docs in this folder go deeper on each theme.

## One-line pitch

**Merge to main is the deployment.** Infrastructure, pipelines, metrics and dashboards all live in one repo. You change files, the pull request shows exactly what will happen (a plan, a test build, a live preview), a human reviews it, and merging makes it so.

## Context: what the demo is

- A working prototype on a personal Google Cloud project, built to produce verified steps to hand to IT. Not production, not company data.
- All data is made up: a fictional outdoor gear shop (jackets, boots, backpacks, tents; collections such as Summit, Trail, Coast; tiers Essential / Pro / Expedition).
- The BI site in the screenshots is called **Iris**. It reads dashboards (YAML files) from git and gets numbers from a semantic layer (Cube) on top of BigQuery.
- You (the slide-building Claude) likely know the team's *current* process better than this pack does. Use these assets to show the *proposed* process, and contrast it with today's where it helps.

## Message 1: small changes should look small

- Show what a small change looks like today, then show the same kind of change here.
- Today, much of what gets pushed is code that's too complicated to review properly, so in practice it isn't reviewed line by line.
- Here, a dashboard change is a few lines of YAML ([infographics/06-a-small-change.png](../infographics/06-a-small-change.png)). A new dashboard is one file of about 70 lines. A new scheduled job is one folder. See real PR sizes in [infographics/15-pr-sizes.png](../infographics/15-pr-sizes.png).
- Show the code underneath the process, not just the process: the YAML, the job folder, the Terraform. The point is that a person can read it.

## Message 2: Terraform (infrastructure as code) changes how we work

Benefits the presenter wants to make (details in [03-terraform.md](03-terraform.md)):

1. **Everything is version-controlled.** Every resource we've created has a complete history, including resources we've since removed and the configs they had in the past.
2. **Nothing changes silently.** Every change has a commit, ideally goes through review, and is documented in a PR description: who made it, when, and why.
3. **The big one: how it changes working with AI.** We still let AI contribute to and help maintain our infrastructure, but it no longer does it by connecting directly to GCP. It does it through Terraform, in a PR we review.
4. **AI gets the complete picture more easily.** LLMs are big text-processing machines. Rather than making lots of gcloud API calls to work out what exists, the AI reads the codebase and sees everything we manage, in one place.
5. **Security.** We can restrict our own direct access to GCP because we no longer need to do things in GCP by hand. That reduces the blast radius if any account is compromised. With required PR reviews, even a compromised account can't change production on its own.
6. Plus the others listed in [03-terraform.md](03-terraform.md) (reproducibility, consistency, cost visibility, and more).

## Message 3: the BI tool makes changes easy, without making us depend on Claude

Details in [04-bi-tool.md](04-bi-tool.md).

- Click a block on a dashboard and jump straight to the lines in the YAML that define it. That makes it possible to change things **without Claude**.
- The goal is a data platform that can be maintained entirely with Claude, **without becoming Claude-dependent**. Everything can still be done by hand; Claude makes it faster, it isn't the only way.
- Three ways to make the same change (edit mode, open in editor, ask Claude) all produce the same YAML, the same PR and the same review.

## Message 4: be honest about the trade-off

- The BI site itself (Iris) continues to be vibe-coded. That's how it's built already, and it stays that way.
- What changes is the separation: the vibe-coded part that we don't review line by line is kept apart from the part that actually matters to us, meaning what data is requested, how metrics are defined and who can see what. Those live in small files that we do review.
- That makes the whole thing much more manageable. See [infographics/05-two-layers.png](../infographics/05-two-layers.png).

## Message 5: previews on every PR (and why that matters for AI agents)

Details in [05-previews-and-agents.md](05-previews-and-agents.md).

- Today, to see a change you run it locally. There's no shareable dev link a reviewer can open to see how a dashboard will look.
- Here, every dashboard PR already gets a preview link on real data.
- The idea to propose: each PR gets a short-lived dev environment of the **whole pipeline** (dbt models, metrics, dashboards), automatically, just by opening the PR. Merging to main cleans those dev resources up, and production is one-to-one with what you saw in the preview.
- This speeds us up a lot, and becomes really important once AI agents are opening PRs: it's easy to see exactly what a change will do, so we can review agents' work properly again, check the preview, and approve.
- This is how many companies are working now: agents do a lot of the coding; humans write the spec and review the change.

## Suggested arc (one option)

1. Today's pain: big, hard-to-review changes; no shareable preview; console changes nobody sees.
2. The idea: merge to main is the deployment ([infographics/01](../infographics/01-merge-to-main.png), [02](../infographics/02-architecture.png)).
3. Show it: a dashboard (flow stills in `images/flows/dashboard/`), a job (`images/flows/python-job/`), infrastructure (`images/steps/tf-*`).
4. Show the code: repo structure (`images/repo/`), code slides (`images/code/`), small diff (infographic 06), PR sizes (15).
5. Why Terraform (07, 08, 09, 10, 11).
6. The BI tool: three ways to edit (12), edit mode and Ask Claude stills, open in editor, chart gallery for breadth.
7. Trade-off: vibe-coded platform vs reviewed content (05).
8. What's next: per-PR preview environments (13) and agents + humans (14).
