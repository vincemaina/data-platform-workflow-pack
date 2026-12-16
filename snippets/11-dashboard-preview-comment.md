# The preview link on a dashboard PR

**Use for:** the "shareable preview" point: what a reviewer sees on the PR. Still: `images/flows/dashboard/04-preview-link-comment.png`.

**Bot comment on PR #40**

```markdown
### Dashboard preview

This branch is live on bi-platform with `?ref=` (sign-in needed). It updates with every push. Merging publishes it.

| Dashboard | Change | Preview |
|---|---|---|
| `dashboards/product/range-review.yaml` | **new** | [open](https://<site>/?ref=dashboards%2Frange-review#/d/range-review) |
```

How it works: the site reads dashboards from git, and `?ref=<branch>` makes it read the branch. No build, no deploy, no extra infrastructure.
