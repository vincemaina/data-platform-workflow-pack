# A metric is defined once

**Use for:** the semantic layer point: dashboards say `net_sales`; how it's calculated lives in one reviewed place.

**cube/model/cubes/sales.yml (one measure)**

```yaml
      - name: net_sales
        title: Net sales
        description: Net sales after discounts, excluding shipping and VAT, successful orders only. The headline sales number.
        sql: "{CUBE}.net_sales_gbp * {CUBE}.rate_from_gbp"
        type: sum
        filters: [{sql: "{CUBE}.is_successful"}]
        format: currency
        meta: {format: currency, target: sales_targets.net_sales_target}
```
