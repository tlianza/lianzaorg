# lianza.org

Tom Lianza's personal site: a static Hugo site, mostly a timeline of projects. It stays static (no backend).
This repo is **public**: keep secrets and private infrastructure details out of it, including this file.

## Hosting
- Live site = GitHub Pages, behind Cloudflare, deployed by GitHub Actions. **Pushing or merging to `master` publishes the live site.**
- `/blog/` is a separate WordPress install that is not in this repo. Don't create content under `/blog/`; links to it from here are fine.
- The custom domain is set in the repo's Pages settings. `static/CNAME` is only used by branch-based Pages and is kept as a fallback.

## Build
- Needs Hugo 0.173.1 or newer (the minimum is set in `config.toml`): a single binary from https://github.com/gohugoio/hugo/releases. Distro packages are usually too old. No Sass, Node or Go needed.
- The theme is a submodule. In a fresh clone: `git submodule update --init`
- Preview: `hugo server -D`. Build: `hugo --gc` (writes to `public/`, gitignored).
- There are no tests. Verify by building, then looking at `/`, `/projects/` (desktop, mobile width, dark mode) and any page you changed.
- After theme or config changes, also check the list of files in `public/` for anything unexpected.

## Deploy
`.github/workflows/site.yml` builds every pull request, and builds and publishes every push to `master`. It can also be run by hand from the Actions tab.
- Requires Settings > Pages > Source to be "GitHub Actions".
- To upgrade Hugo, change `HUGO_VERSION` and `HUGO_SHA256` together in the workflow, and `min` in `config.toml` if needed.
- To roll back, revert the commit on `master`.
- The `gh-pages` branch is the old, manually built output and is no longer used.

## Layout
- `config.toml`: site config, menu, social links
- `content/projects/`: one entry per project. `content/quotes/`: old quote pages, with aliases for legacy `.php` URLs (keep the aliases)
- `layouts/projects/`: this site's own templates. `list.html` is the timeline, `single.html` the detail page
- `layouts/` (everything else): copies of theme files with small changes, see "Theme"
- `assets/css/timeline.css`: site CSS for the projects timeline (light, dark and mobile)
- `static/*.html` (`hotel-points`, `fourfeelings`, `xml-unescape`): standalone mini-apps that don't use Hugo templates. Plain HTML/JS, except `fourfeelings`, which still loads AngularJS 1.0.6 from a CDN
- `themes/KeepIt`: third-party submodule. Never edit it; copy the file to the same path under `layouts/` and edit that

## Adding a project
`hugo new projects/<slug>` creates `content/projects/<slug>/index.md`. Put the screenshot in `content/projects/<slug>/images/` and fill in:

```yaml
---
title: "Project Name"
date: 2026-01-31              # timeline is sorted newest first; shown as "January 2026"
description: "One or two sentences."
technologies: ["React", "Cloudflare Workers"]
timeline_badge_color: "primary"   # primary | success | warning | danger | info
fontawesome_icon: "fa-ship"       # Font Awesome 6 free *solid* icon
resources:
- name: featured                  # must be exactly "featured"
  src: "images/screenshot.png"
project_url: "https://example.com/"
---
Longer body text for the detail page.
```

- The timeline shows `description` if set, otherwise the body, cut to about 180 characters with a "Read more" link. The detail page shows the body, or `description` if there is no body.
- `resources` only works in a bundle (`<slug>/index.md`), not in a single `<slug>.md` file.
- For extra images in the body, use a plain `<img src="images/..." alt="...">`: the theme stretches Markdown images and drops their alt text.
- If a project's site goes away, remove `project_url` and keep the entry.

## Theme
KeepIt was archived upstream in December 2026; the submodule is pinned to its final commit, so fixes for future Hugo versions have to be made here.
- `config.toml` imports only some of the theme's folders and sets `ignoreConfig`. Keep it that way: the theme ships demo posts and placeholder social links that would otherwise be published.
- Overrides and why: `baseof.html`, `head/seo.html`, `index.rss.xml` (`.Site.LanguageCode` was removed from Hugo; `baseof.html` also drops the comments button), `head/link.html` (loads the precompiled CSS), `home/profile.html` (avatar links to `/blog/`).
- `assets/css/keepit.css` is generated, don't edit it. Hugo no longer compiles Sass without Dart Sass, so it is committed. Regenerate with:
  `sass -q --no-source-map --style=compressed themes/KeepIt/assets/css/style.scss assets/css/keepit.css`
- Theme features that compile Sass at build time (such as the music and `style` shortcodes) won't work without Dart Sass.

## Gotchas
- Cloudflare and browsers can each cache CSS, JS and images for about 10 minutes, so right after a deploy new HTML can load with old CSS. Load site CSS/JS through `resources.Get ... | fingerprint` so its URL changes with its content. When checking a deploy, fetch the plain URL too: adding a query string bypasses the cache.
- `static/fourfeelings.html` has no doctype, and its full-height layout depends on quirks mode. Adding a doctype needs a CSS fix too.
