# ripple_effect_docs

The documentation site. Astro 7 + Starlight 0.42, TypeScript, pnpm, deployed on
Vercel at **docs.ripplefx.app**.

**Its own repository, and public**, so that anybody can propose a change to a
page: Starlight's *Edit page* link opens the file here on GitHub. It is also a
submodule of the website's repository, which is **private**, at `docs-site/`,
and that one is a submodule of the app's, so the app's tests read these pages
at website/docs-site/. It was split out of the website's repository on
2026-11-17 with its history; a `#NN` in an older commit message names a pull
request there, and is written out in full so that GitHub does not link it to
one here.

**Paths starting `../` in the CLAUDE.md files and in `src/shots.ts` are the website
repository's**, and resolve only in a checkout of this as its submodule. A
contributor working from a plain clone of this repository has none of them and
needs none of them to change a page: they are the maintainer's notes on what
has to stay consistent with the landing page.

**Licences:** the prose and the pictures under `src/content/` and
`src/assets/`, and `src/node-prose/`, are CC BY 4.0 (`LICENSE-docs`); the
site's code is MIT (`LICENSE`). Neither covers the Ripple Effect name or mark.
A contribution comes in under the same licence, under GitHub's terms of
service, so there is no contributor agreement.

Paths into the website's or the app's repository are written without
backticks, so the harness's CLAUDE.md link check does not look for them here.

## Where things live

| Path | Scope |
|---|---|
| `src/CLAUDE.md` | the two languages: locales, the Italian glossary, the arrival redirect |
| `src/content/CLAUDE.md` | the pages: Diátaxis layout, sidebar, redirects, sources of facts, versioning, llms.txt |
| `src/styles/CLAUDE.md` | the theme: cascade layers, tokens transcribed from the website, fonts |
| `src/components/CLAUDE.md` | the two overridden components, screenshots and the generated nodes reference |

## Verifying a change

```sh
bash tool/check.sh   # Biome, Prettier (.astro), astro check, build: CI runs the same
```

## pnpm-workspace.yaml stops pnpm walking up

**`pnpm-workspace.yaml` exists here to stop pnpm walking up.** Checked out as
the website's submodule, this directory sits under the landing page's
workspace root at `../pnpm-workspace.yaml`, and pnpm resolves to the *nearest*
one. Without a file here, installing in this directory would install into that
root — one lockfile for two projects that share no dependency.

## Code blocks are configured, not styled

Expressive Code composes its own rules at build time from values, and a
stylesheet cannot reach most of them — so the frame is described in
`astro.config.mjs` under `expressiveCode.styleOverrides`, in the same tokens as
everything else: the card surface, the hairline, the small radius, no shadow.
Not every key gets through; Starlight sets some of them itself afterwards, and
`frames.editorBackground` is one of those. It lands on `--card` anyway.

The syntax colours are deliberately left to Shiki's defaults. The app's Python
editor has a palette of its own and matching it is real work; a half-matched one
would be worse than an honest borrowed one.

**`astro build` does not invalidate the Expressive Code stylesheet, and the
failure looks like something else entirely.** Change `styleOverrides`, rebuild,
and the emitted file gets a new content hash while the `<link>` in the HTML
keeps the old one — so the stylesheet 404s and every code block loses its
frame, its background and its copy button in one go. It reads exactly like a
config that broke Expressive Code, and it is a cache. `rm -rf dist .astro
node_modules/.vite` before believing anything about a code block.

## What is deliberately not here

- **React.** Tailwind is in, so a class list pasted from a landing-page
  component means the same thing on this side — which is what "reuse the Velora
  components" mostly amounts to, since the ones worth reusing are presentational
  and their value is the class list. Nothing yet needs a client island, and
  Starlight's chrome is Astro. `astro add react` is the one command when a
  component arrives that genuinely has state.
- **A link back to the landing page.** The navbar and footer over there point
  here — `siteConfig.links.docs`, one string — and the download icon in this
  header points at `ripplefx.app/download`. Nothing else crosses over; the two
  sites share a token block and that is all.
