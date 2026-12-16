# dashboards

Dashboards as code for bi-platform, the BI site (github.com/vincemaina/bi-site). Each `.yaml` file is one dashboard.
Its folder is its folder in the site, and its file name is its address (`#/d/<file name>`).

- **What's live is `main`.** The site reads this folder from git. Merging a PR publishes it, and reverting the PR
  unpublishes it. A branch can be previewed with `?ref=<branch>`.
- **Every number comes from the semantic layer** (`cube/`). A dashboard names a `source` (`sales`) and its
  measures and dimensions (`net_sales`, `channel`, `order_week`). It never contains SQL.
- **Who can see a dashboard** is set by its `viewers:`. Groups are defined in `access/groups.yaml`, which is always
  read from `main`, so a preview branch can't grant itself access.
- The format is bi-site's `schema/dashboard.schema.json`, and `docs/blocks.md` there lists the blocks.

These four came from the Malloy-based demo and run unchanged on Cube.
