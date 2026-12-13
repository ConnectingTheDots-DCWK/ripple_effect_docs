# src/components: overrides and screenshots

The components under `src/components/`: the two Starlight overrides, `Shot` and `NodePreview`, with the shot list `src/shots.ts` and the generated `src/node-types.ts`. Root: `../../CLAUDE.md` (mandatory).

See also:
- `../styles/CLAUDE.md` (mandatory): everything else is reached with CSS

## Two components are overridden, and only two

`SiteTitle`, because the name of the product is in it. Starlight renders
`title` as a single run of text in the accent colour, and the app's wordmark is
the display name with the second word in the accent, beside the mark — the
shape every other surface has. The mark is drawn from the same three-ring table as
apps/editor/lib/src/widgets/app_brand.dart rather than imported, because there is no logo
file to import. `title` in the config stays "Ripple Effect": that is what
belongs in a `<title>`, a search result and a browser tab.

`ThemeSelect`, because Starlight's is a three-option `<select>` and the landing
page's is a two-state icon button, and the same product offering the same
setting through two different affordances is exactly the seam this pass exists
to close. It writes Starlight's own `starlight-theme` key and `data-theme`
attribute, so the inline `ThemeProvider` still applies the choice before first
paint; nothing re-implements persistence.

**The cost is the "Auto" option and it is a real loss**, not a tidy-up: a reader
who wants the docs to follow their operating system can no longer say so, and
clearing the preference needs devtools. The landing page has always had that
limitation, which is the trade — restoring it means a three-state control on
both sites, not just this one.

Everything else was reached with CSS. An override is a component frozen at the
version it was copied from, and each is a thing to re-read at every Starlight
upgrade; these two earn it because neither is reachable from a stylesheet.

**The splash hero is the case worth knowing about**, because overriding it was
the obvious move and the wrong one. Its buttons are `<LinkButton>`, which is
also what a button in prose is — so styling `.sl-link-button` fixes the hero and
every other button at once, with no fork. Only the *shape* was ever wrong.

**A `<button>` in our own markup needs `bg-transparent` spelled out.** Only
Tailwind's theme and utilities are imported here, not Preflight, so a button
keeps the user agent's `buttonface` fill and renders as a grey lozenge. The
theme toggle shipped looking exactly like that until it was screenshotted.

## Screenshots

`src/shots.ts` is the shot list and `src/components/Shot.astro` draws one —
the landing page's `screenshots.ts` + `screenshot.tsx` in Astro, with the
same three states decided by which files exist under `src/assets/screenshots/`:
neither file draws the brief in a dashed frame, one file renders in both
themes, both render as a pair with one hidden per theme. There is no `theme`
prop, for the reason the landing page's component has none.

The pair is hidden with Starlight's own `light:sl-hidden` / `dark:sl-hidden`
utilities, keyed on `[data-theme]`. A Tailwind `dark:` variant would also
work here and would be a second spelling of the same thing.

**A shot is drawn at its own size, not the protocol's.** The captures are not
all 1600×1000 — the component editor is wide and short, the file tree nearly
square — so the component passes no `width`/`height` and lets Astro read each
file's dimensions off the import. And `h-auto` on the `<img>` is load-bearing:
this site skips Tailwind's preflight, so nothing resets the `height`
attribute Astro emits, and `w-full` alone stretched every shot to it.

**Every slot renders but `dictation`**, which is still wrapped as
`{/* TODO(shots): … */}` because no capture of it exists — a slot whose file
has not landed would draw its brief in a dashed frame, and a page of those
is not something to deploy. Uncomment it when its file lands under
`src/assets/screenshots/`; `grep -rn "TODO(shots)"` is the list.

**The captures are taken by a script, not by hand** — `melos run
editor:docs:shots` in the application repository
(tool/screenshots/), which reads both shot lists and keeps a recipe per
slug. A new slot is a brief here and a recipe there.

**A misspelt `name` fails the build, not `astro check`.** The component's
props are typed, but an MDX page's use of them is not checked, so the guard
is a thrown error in the component naming the shot. Pages that use `<Shot>`
are `.mdx` for the import; pages that do not stay `.md`.

**The nodes reference is generated, and so is the table behind it.**
`reference/nodes.mdx` and `src/node-types.ts` are both written by `melos run
docs:nodes` in the app repository (apps/editor/test/tool/generate_node_docs_test.dart),
out of `buildNarrativeRegistry()` and `buildMacroRegistry()` — a card's prose
lives on its prototype, where the app shows it in *About this node*, and the
page is that prose laid out. **Do not edit either by hand**: the next run puts
it back. A wording change on the page is a wording change in
apps/editor/lib/src/graph/definitions.dart, and the sections come out in the order the
Create menu offers them, under the categories it groups them by.

What is *not* about one card is hand-written here, in `src/node-prose/`:
`preamble.md` is everything above the first heading, `<category>.md` is the
paragraph under a category's heading, and `footer.md` is the page's
`## Related`, after the last card.
Those files are outside `src/content/`, so Astro never serves them as pages of
their own. Rerun the generator beside `docs:node-shots` when a card changes,
and commit both results on this side.

**`NodePreview` is `Shot` for one card.** It reads `src/node-types.ts` —
`<NodePreview
type="…">` fails the build on a type not in it, and looks for
`src/assets/screenshots/nodes/<type>-<dark|light>.png` — the card alone,
cropped out of the canvas, at a third of the page's width. No manifest entry
per card: the brief is the same sentence forty times. **These are not
captured by hand.** `melos run editor:docs:node-shots` in the app repository
(apps/editor/test/tool/generate_node_shots_test.dart) renders every card the two
palettes offer through the real `GraphViewer`, in both themes, in the
house faces the app bundles, and writes the files here — two per type, and
it names any file left over from a type that has gone; rerun it when a card
changes or one is added, and commit the result on this side. It is on the
app's release checklist, since a release is when cards have changed.

Several slots are the landing page's shots exactly, and their briefs say so.
Copy those from the landing page's ../public/screenshots/ rather than
capturing them twice — a copy, not a symlink, because the two are separate
repositories. The capture protocol is the landing page's,
../docs/screenshots.md.
