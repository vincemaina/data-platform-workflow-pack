# More graphics you could build

Flow-type diagrams are in `diagrams/` as SVG with Mermaid sources; the easiest way to make a new one is to write Mermaid. The slide-style infographics in `infographics/` are HTML (sources in `infographics/src/`, 1920×1080, plain CSS, no build) rendered to PNG. Edit the HTML and re-screenshot, or rebuild them in your own style. Ideas not yet built:

1. **Today vs proposed, side by side.** Two swimlanes for the same small dashboard change: today's steps (you know these) vs write YAML → PR with preview → approve → merge. Count the steps and hand-offs.
2. **"Where can a change go wrong?"** Today: unreviewed console changes, local-only previews, large diffs. Proposed: each risk mapped to the control that catches it (plan, preview, validator, review, revert).
3. **Anatomy of a dashboard YAML.** Annotate `code/dashboards/range-review.yaml`: title, filters, defaults, a block, a metric name, width.
4. **Anatomy of a job folder.** Annotate `code/jobs/bank_holidays/job.yaml` and what each key becomes in GCP.
5. **The metric chain.** One number on a dashboard traced back: block → Cube metric (`code/cube/sales.yml`) → dbt mart → raw table → job.
6. **Timeline of the prototype.** From empty project to full platform in two days, from `git log` (see infographic 08).
7. **Cost card.** What runs, when, and what it costs when idle (about zero).
8. **Who does what.** A RACI-style grid: humans spec and review; agents and people write; CI deploys; nobody clicks in the console.
9. **The review checklist.** What a reviewer looks at on each PR type: dashboard (preview link), job (plan), infra (plan), dbt (CI build).
10. **Before/after of AI access.** Already infographic 09; a simpler icon-only version could open the AI section.
