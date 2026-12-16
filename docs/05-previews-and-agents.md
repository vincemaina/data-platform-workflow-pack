# Previews on every PR, and reviewing AI agents' work

Infographics: [13 preview environments](../infographics/13-preview-environments.png), [14 agents and humans](../infographics/14-agents-and-humans.png), [04 dashboard behind the scenes](../infographics/04-dashboard-behind-the-scenes.png).

## The problem today

To see what a change will look like, you run it locally. There's no shareable dev link that a reviewer can open to see how a dashboard will look, so review is either a code read or a screen-share.

## What exists in the prototype now

- **Dashboards:** every PR that touches a dashboard gets a bot comment with a preview link (the live site pointed at the branch). Anyone signed in can open it.
- **dbt:** every PR builds and tests the models in a CI dataset and comments the result.
- **Terraform:** every PR gets a plan comment.

## The proposal: a preview of the whole pipeline per PR

1. Open a PR. CI creates a short-lived environment: dbt builds into a dataset for that PR (e.g. `pr_123`) from the same raw data, and the metrics and preview link point at it.
2. Reviewers open one link and see the real end result: the new model, the new metric, the dashboard.
3. Merge (or close). CI deletes the PR environment. Main runs the same code, so production is one-to-one with what was previewed.

Cost: close to zero when idle. Datasets are small and are deleted when the PR closes.

## Why it matters more with AI agents

- More code is being written by agents that open PRs. Without previews, reviewing that work means reading large diffs and hoping.
- With small plain-file changes, a plan, tests and a live preview attached to every PR, a human can check exactly what an agent's change will do, then approve.
- The split many companies are moving to: **humans write the spec and review the change; agents do the coding.** This setup is what makes that review possible.
