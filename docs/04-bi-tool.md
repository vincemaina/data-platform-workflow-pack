# The BI tool (Iris)

Infographics: [12 three ways to edit](../infographics/12-three-ways-to-edit.png), [05 two layers](../infographics/05-two-layers.png), [06 small change](../infographics/06-a-small-change.png). Stills: `images/flows/edit-mode/`, `images/flows/ask-claude/`, `images/steps/bi-1-open-in-editor.png`, `images/gallery/`, `images/dashboards/`.

## What it is

- A website that renders dashboards from YAML files in the repo. Blocks (KPIs, lines, bars, pies, heatmaps, treemaps, tables, text, custom HTML, P&L-style statements) name metrics from the semantic layer; there is no SQL in a dashboard.
- On the deployed site: view dashboards, filter, and preview any branch with `?ref=`.
- In local dev mode: edit mode, Ask Claude, and Open in editor.

## Key points

- **Click a block, get its lines.** Open in editor jumps to exactly the YAML that defines a block. That makes it practical to change things yourself, without Claude.
- **AI-assisted, not AI-dependent.** The aim: a platform that can be maintained entirely with Claude, but where everything can still be done by hand. Claude makes it faster; it is never the only way.
- **Three ways, one result.** Edit mode (point, drag, resize), open in editor (type it), Ask Claude (describe it). All three write the same YAML, which goes through the same PR, preview and review.
- **Ask Claude is scoped.** It edits only the selected dashboard's file and then runs the same validator as CI.
- **Breadth:** `images/gallery/` has one card per block type with the YAML beside it. `images/dashboards/` has six full dashboards.

## The trade-off (say it out loud)

- The site's own code (~6k lines of JavaScript) is vibe-coded and will stay that way. It's judged by testing and use, not line-by-line review.
- What we *do* review line by line is the content: dashboards (7 dashboards are 613 lines of YAML in total), metric definitions, dbt models and Terraform.
- Separating the two puts review effort where correctness matters: what data is requested, how it's calculated and who can see it.
