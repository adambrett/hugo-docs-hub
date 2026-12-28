---
title: Settings
weight: 10
group: Reference
---

## Navigation

The menu follows the order of the pages, including the home page.
Give consecutive pages the same group to put them under one heading.

| File | Group | Weight |
| --- | --- | --- |
| `_index.md` | Getting started | 1 |
| `writing.md` | Getting started | 2 |
| `settings.md` | Reference | 10 |

## Source links

To add a repository link to the header and footer, set the repository
address in `hugo.toml`.

```toml
[params.docs]
  repository = "https://github.com/adambrett/hugo-docs-hub"
```

See the [README](https://github.com/adambrett/hugo-docs-hub#readme)
for the full list of settings.
