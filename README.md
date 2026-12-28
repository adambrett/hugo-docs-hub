# Hugo Docs Hub

Hugo Docs Hub is a Hugo Module theme for technical documentation.
[Browse the example](https://adambrett.github.io/hugo-docs-hub/) or
press `/` on any page of the example to search the guides.

Write each guide in Markdown. The same titles, groups and weights that
organise the menu also determine the reading order. Hugo builds the
search index alongside the pages, so the site runs on a static host.

## Installation

From the directory containing `hugo.toml`, initialise a module using
the site's own repository path. Skip this command if `go.mod` exists.

```sh
hugo mod init github.com/owner/project
```

Add the import to `hugo.toml`. This configuration is enough for a
new site.

```toml
baseURL = "https://example.org/manual/"
title = "Field notes"
locale = "en-GB"
disableKinds = ["taxonomy", "term", "rss"]

[[module.imports]]
  path = "github.com/adambrett/hugo-docs-hub"

[markup.tableOfContents]
  endLevel = 2

[markup.highlight]
  style = "dracula"
```

Install the theme and commit `go.mod` and `go.sum` with the site.

```sh
hugo mod get github.com/adambrett/hugo-docs-hub@v1.0.0
```

## Basic usage

Create `content/_index.md` for the home page.

```markdown
---
title: Introduction
group: Getting started
weight: 1
---

Read the [installation guide](install.md).
```

Save the second page in `content/install.md`.

```markdown
---
title: Installation
group: Getting started
weight: 2
---

## Requirements

Install Git before cloning the project.
```

Run `hugo server` and open the address it prints. Follow the installation
link or use **Next** at the foot of the introduction.

## Navigation and search

- Set a distinct `weight` on each page, including the home page. Lower
  weights come first. Keep pages in the same `group` together to give
  them a single heading. Pages without a group appear under **Guides**.
- Link to a heading with `[Requirements](install.md#requirements)`. Hugo
  resolves the Markdown filename relative to the current page and
  includes the path from `baseURL` in the resulting link.
- Use level two headings for the table of contents. Increase
  `markup.tableOfContents.endLevel` to include deeper headings.
- Press `/` to search titles and page text, Enter to open the first
  result or Escape to close the dialog. The browser downloads the
  index on the first search. Page links work without JavaScript.

## Repository and footer

All five settings are optional. Set `repositoryLabel` to change the
default GitHub label for another host.

```toml
[params.docs]
  repository = "https://github.com/owner/project"
  repositoryLabel = "GitHub"
  license = "BSD-3-Clause"
  licenseURL = "https://github.com/owner/project/blob/main/LICENSE"
  authorURL = "https://example.org/"
```

Omit `repository` to hide the source links. Omit the licence and author
settings as well to remove the footer.

## Requirements

Use Hugo 0.173.1 or newer, Go and Git. The theme uses plain CSS and
JavaScript. The example also needs GNU Make and Bash.

## Contributing

### Pull requests

1. Fork the repository.
2. Create a branch for the change.
3. Open a pull request against `main`.

### Style guide

Keep the templates compatible with Hugo's standard build and format
Markdown with rumdl. Check the menu and search on a narrow screen
when changing the layout.

### Tests

Run `make test` to build the example and check its navigation, links
and search index. Add a check for any new behaviour. The example's
`go.mod` points at the parent directory, so `make run` previews local
theme changes at <http://localhost:1313/>. Set `HUGO_PORT` to choose
another port.

## License

[BSD 3-Clause](LICENSE)
