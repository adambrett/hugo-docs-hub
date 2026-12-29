---
title: Adding a guide
weight: 2
group: Getting started
---

Create `content/backups.md` with a title, a group and a weight in the
front matter.

```markdown
---
title: Backups
group: Maintenance
weight: 20
---

## Creating a backup

Copy the data directory before upgrading the application.
```

## Linking to a heading

Use the Markdown filename in links between guides. To open the first
heading on the new page, write `[Create a backup](backups.md#creating-a-backup)`.

## Choosing a weight

Hugo sorts the pages by weight. Leave gaps between groups so that a
new page can fit between two existing ones. The [navigation settings](settings.md#navigation)
show how this example orders its pages.
