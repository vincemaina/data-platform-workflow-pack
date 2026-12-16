# A whole dashboard

**Use for:** showing a complete dashboard is one readable file (this one is 67 lines). Screenshot: `images/flows/dashboard/10-live-for-everyone.png`.

**dashboards/product/range-review.yaml**

```yaml
# yaml-language-server: $schema=../.schema/sales.json
# $schema: ../.schema/sales.json
# How the outdoor range is selling. Made-up data.
title: Range review
description: Which collections, categories and tiers drive sales, and when in the year they sell.
owner: Data team
status: live
viewers:
  - group:product@example.com
  - group:data@example.com
source: sales

filters:
  - field: order_date
    label: Period
    type: date
    default: last_52_weeks
  - field: channel

blocks:
  - type: kpi
    title: Net sales
    measure: net_sales
    compare: last_year
    trend: order_week
    width: 4
  - type: kpi
    title: Units sold
    measure: units
    compare: last_year
    trend: order_week
    width: 4
  - type: kpi
    title: Average order value
    measure: aov
    compare: last_year
    trend: order_week
    width: 4

  - type: pie
    title: Net sales by tier
    x: tier
    y: net_sales
    width: 4
  - type: bar
    title: Units by category and tier
    x: category
    y: units
    series: tier
    stacked: true
    width: 8

  - type: line
    title: Net sales by month
    description: The January sale, the spring hiking season and Christmas.
    x: order_month
    y: net_sales
    series: category
    width: 12

  - type: heatmap
    title: Net sales by collection and month
    description: Darker is more.
    x: order_month
    series: collection
    y: net_sales
    width: 12
```
