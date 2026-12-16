# Ask Claude, in the BI site

**Use for:** the "AI-assisted, not AI-dependent" point. Stills: `images/flows/ask-claude/`.

**What the user types, with the "Units by month" chart selected**

```text
Show net sales instead of units, split by tier instead of category
```

What happens: the site starts Claude Code locally with the selected block's file and lines. Claude may edit only that dashboard file. Then the same validator as CI runs (`node tools/check.mjs`). The chart reloads. The result is the diff in `05-small-change-diff.md`, reviewed and shipped like any other change.

The same change by hand: click the block, **Open in editor** jumps to its lines, edit 3 values.
