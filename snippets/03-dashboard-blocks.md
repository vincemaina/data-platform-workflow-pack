# Dashboard blocks, one of each type

**Use for:** a "what can a dashboard do" slide, or next to the chart gallery images (`images/gallery/`). Each block names metrics from the semantic layer; there is no SQL.

**kpi: "Average order value" (from dashboards/product/basket-health.yaml, lines 22–27)**

```yaml
- type: kpi
  title: Average order value
  measure: aov
  compare: last_year
  trend: order_week
  width: 3
```

**line: "Average order value by week" (from dashboards/product/basket-health.yaml, lines 47–52)**

```yaml
- type: line
  title: Average order value by week
  x: order_week
  y: aov
  series: channel
  width: 7
```

**bar: "Discount rate by category" (from dashboards/product/basket-health.yaml, lines 53–59)**

```yaml
- type: bar
  title: Discount rate by category
  x: category
  y: discount_rate
  horizontal: true
  labels: true
  width: 5
```

**table: "By collection" (from dashboards/product/basket-health.yaml, lines 61–66)**

```yaml
- type: table
  title: By collection
  dimensions: [collection]
  measures: [orders, aov, units_per_order, discount_rate, refund_rate]
  sort: orders desc
  width: 12
```

**text: "About these numbers" (from dashboards/product/basket-health.yaml, lines 68–73)**

```yaml
- type: text
  title: About these numbers
  markdown: |
    **Average order value** and **units per order** count completed orders only. **Discount rate** is discount as a
    share of gross sales. **Refund rate** is refunded orders as a share of all orders.
  width: 12
```

**pie: "Net sales by channel" (from dashboards/trading/sales-mix.yaml, lines 22–26)**

```yaml
- type: pie
  title: Net sales by channel
  x: channel
  y: net_sales
  width: 4
```

**treemap: "Net sales by collection and category" (from dashboards/trading/sales-mix.yaml, lines 39–46)**

```yaml
- type: treemap
  title: Net sales by collection and category
  description: Each box is a collection; the boxes inside are its categories, sized by net sales.
  x: collection
  series: category
  y: net_sales
  height: 380
  width: 12
```

**heatmap: "Net sales by store and week" (from dashboards/trading/sales-mix.yaml, lines 48–54)**

```yaml
- type: heatmap
  title: Net sales by store and week
  description: Darker is more. Read across for a store's run of weeks, and down for which stores led a week.
  x: order_week
  series: store
  y: net_sales
  width: 12
```

**html: "How each channel's sales split by category" (from dashboards/trading/sales-mix.yaml, lines 57–65)**

```yaml
- type: html
  title: How each channel's sales split by category
  description: The thickness of each band is net sales. Hover a band for the figure.
  file: sales-mix.flow.html
  dimensions: [channel, category]
  measures: [net_sales]
  limit: 100
  height: 340
  width: 12
```
