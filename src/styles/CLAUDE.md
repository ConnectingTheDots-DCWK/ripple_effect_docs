# src/styles: the theme

The stylesheet under `src/styles/` that turns Starlight into the house style. Root: `../../CLAUDE.md` (mandatory).

See also:
- `../components/CLAUDE.md` (optional): the two components a stylesheet could not reach

## Why the house style is copied rather than shared

The house style is transcribed in the landing page's ../src/app/globals.css,
and `src/styles/tokens.css` is a transcription of that transcription. A change
to one is a change to the other by hand, in two repositories now; a shared
package would be a third thing to publish for one file of tokens.

## The stylesheet is the theme, and it is four files

`src/styles/index.css` is the only file `astro.config.mjs` names, and it
declares the order of the rest — `tokens.css`, `chrome.css`, `content.css`.

**`@layer base, starlight, theme, components, utilities, ripple;` is the line
everything rests on.** A later cascade layer beats an earlier one whatever the
selector specificity, so every rule we write wins over Starlight without a
single `!important`. Two consequences that are not obvious:

- **`@astrojs/starlight-tailwind` rewrites every `--sl-color-*` from Tailwind's
  own palette, inside `@layer utilities`.** If `tokens.css` were imported before
  it, or sat in an earlier layer, the whole theme would silently revert to zinc
  and indigo. That is the only reason the `ripple` layer exists.
- **A Tailwind utility written in one of our components lands in `utilities` and
  therefore loses to anything in `ripple`.** The line that keeps them apart:
  rules in `ripple` target Starlight's own markup, which we do not control the
  classes of; our own components are styled with utilities.

Tailwind rewrites that `@layer` statement on the way out — the emitted CSS says
`@layer starlight,theme,components;` and orders the rest by where their blocks
first appear. That is a correct optimisation and the order survives it, but it
means the guarantee now lives in the *import order* of `index.css`. Reordering
those imports is not cosmetic.

**Overriding Starlight's components was the wrong first instinct and mostly
avoided.** `starlight-theme-exquisitus` — the theme held up as doing much more
than a palette swap — is six CSS files and exactly one component override. What
read as "still flat old Starlight" here was never the colours; it was the
*shapes*: square corners, a solid accent slab for the current page, a search
control shaped like a button rather than an input, links with no resting
affordance. All four are reachable from a stylesheet, and the house answer to
all four is the same one — a hairline, a radius from `AppRadius`, a tonal fill,
no shadow.

**Starlight has already drawn most of the lines, one element up.** The first
version of this pass added a bottom border to `.header` and a rail to the
sidebar's nested `ul`, and both appeared as a *second* line a pixel from the
first: `PageFrame.astro` borders the wrapper around `.header`, and
`SidebarSublist.astro` rails `ul ul li` rather than the `ul`. Because the
hairline variables are already pointed at `--border` in `tokens.css`, those
dividers were the right colour before anything was written — so the rule is to
check for an existing one before adding a divider anywhere. The same applies to
the mobile contents strip and the panel above the page footer.

`tokens.css` carries the hexes verbatim from `globals.css`, the same way that
file carries them from packages/ripple_theme/lib/src/app_tokens.dart in the
app. A diff between the three is a real diff. But three things make the
mapping a translation, and each is a way to get it silently wrong:

- **Starlight is dark-first and the landing page is light-first.** Starlight
  puts dark in `:root` and light in `:root[data-theme='light']`; the site does
  the opposite. The blocks here are in the reverse order to their source, and a
  value moved across without being swapped is a value in the wrong mode.
- **The theme switch is a different mechanism.** Starlight writes `data-theme`
  on the root element; the landing page uses next-themes and a `.dark` class.
  `@astrojs/starlight-tailwind` redefines Tailwind's `dark:` variant against
  `[data-theme=dark]`, so a class list pasted from a landing-page component
  behaves — but a hand-written `.dark` selector will never match.
- **`--sl-color-white` is not white and `--sl-color-black` is not black.** They
  are roles — "furthest from the page" and "the page" — and they swap actual
  colours between modes.

**The one deliberate inversion of Starlight is the whole reason it looks like
itself.** The house rule is that *the page is the grey one and a card sits
lighter on it, in both modes*. Starlight's dark already agrees; its light does
not — a white page with a faintly grey nav, which is the dent the rule exists
to avoid. So `--sl-color-bg` points at `--background` and both chrome surfaces
at `--card`, which fixes light and leaves dark alone.

Starlight's grey ramp has seven steps and the site has three. The gaps are
`color-mix`ed between the two anchors rather than invented, so the ladder stays
tied to the same hexes. The same trick does the aside colours in one formula
instead of a table per mode: `-low` mixes toward the page and `-high` toward
the text, and since those two swap places between modes, one expression is
correct in both.

Asides are keyed by hue rather than by meaning — note is blue, tip is purple,
caution is orange, danger is red — so the app's own `AppStatus` colours land on
them by name. A caution here is the same amber as a caution in the app's
messages panel. **Blue and purple are the ink, `--foreground`, not the
accent.** They pointed at `--primary` and `--brand` while those were the ink;
since Lamplight made the accent ember, an ember note would spend the chrome's
one hue on a tinted box, and the accent is a pointer rather than a paint.

**The file is deliberately unlayered.** Starlight's props live in
`@layer starlight.base`, and unlayered CSS beats layered CSS regardless of
order — that is what makes a plain `customCss` file an override at all. Adding
Tailwind brings a `@layer` declaration with it, and that is the one change that
could quietly stop these rules from winning.
## starlight-theme-obsidian was tried and does not work

It is worth knowing so nobody spends an afternoon on it twice. The theme and
its `starlight-site-graph` dependency were both last published **2025-08-31**,
against Starlight 0.33; Starlight is now 0.42 and Astro is 7.x. Installed
against current versions it fails at `astro:config:setup`:

```
[AstroUserError] Invalid options passed to "starlight-site-graph-integration"
  Hint: Invalid input: expected map, received object
```

Its peer range is an open `>=0.33.0`, so nothing warns at install time. It also
overrides five Starlight components, which is the most version-fragile surface
there is. Since its colours were going to be replaced by the theme above
anyway, what it was actually buying was the graph and backlinks — and that is
the half that is broken.

## Fonts are self-hosted, and that is load-bearing

Geist and Geist Mono come through Fontsource rather than from Google, which is
the same choice `next/font` makes on the landing page. The site's privacy page
states it as a fact about the whole property — "reading a page here sends no
request to Google Fonts" — so a docs site that pulled a stylesheet from
`fonts.googleapis.com` would make that sentence untrue.
