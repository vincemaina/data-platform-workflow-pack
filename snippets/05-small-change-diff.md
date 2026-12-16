# A small change is a small diff

**Use for:** the "what does a reviewer actually read?" moment. This is the change Ask Claude made in the demo when asked: *"Show net sales instead of units, split by tier instead of category."* Before/after charts: `infographics/src/assets/chart-before.png`, `chart-after.png`.

**dashboards/product/product-performance.yaml**

```diff
   - type: line
-    title: Units by month
+    title: Net sales by month
     x: order_month
-    y: units
-    series: category
+    y: net_sales
+    series: tier
     width: 12
```
