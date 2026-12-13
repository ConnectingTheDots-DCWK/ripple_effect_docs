# src/content: the pages

The pages under `src/content/docs/` (English at the root, Italian under `it/`), their layout in the sidebar, versioning and the generated llms.txt. Root: `../../CLAUDE.md` (mandatory).

See also:
- `../CLAUDE.md` (mandatory): the two languages
- `../components/CLAUDE.md` (optional): screenshots and the generated nodes reference

## The content

**The site is laid out by Diátaxis**: *Tutorials* to learn, *How-to guides*
to do a task, *Reference* to look something up, *Explanation* to understand
why, plus *Start here* and *About*. The conventions — how to tell the four
apart on this site, what a page of each looks like, the cross-linking rule —
are docs/internals/docs-conventions.md in the app repository, which is the
authority; what follows is what the configuration does about it.

**Every page is named in `astro.config.mjs` by slug, in its sub-group.** A
sub-group (*Boards*, *Python*, *The application*…) is a sidebar label and never
a directory, so a page can move between sub-groups without its URL changing:
`how-to/<task>`, `explanation/<topic>`, `reference/<thing>`. A page written and
not named there is reachable by its path and by search and invisible in the
menu — which is how the diagnostics reference shipped the first time. The one
real subdirectory is `reference/python/`, because its slugs predate the
restructure and the app links them; a future JS/TS reference gets a sub-group
beside it.

**Pages relate across types by links, not by sitting together.** Every how-to,
explanation and reference page ends with `## Related`, two to five pages of
*other* types; a tutorial ends with *Where to go next*. A feature is usually
four pages — the explanation, its how-tos, the reference they consult, a node
in the catalog — and the links are what make it one subject.

**A page that moves keeps its old URL as a redirect**, in `redirects` at the top
of `astro.config.mjs`, and a redirect is never removed: an installed build of
the app deep-links pages, and the oldest one in somebody's hands may be years
old. A redirect carries no `#fragment`, so an old anchor lands at the top of
the page. The app's own table of what it links is
apps/editor/lib/src/docs_links.dart; it moves with the site, and its test
resolves every entry against this directory.

Three reference pages are tied to the app and keep their slugs for it. The
MCP page is `kMcpTools` transcribed — every tool's description and every
argument's, in the wire's own words with the reference boilerplate stated
once at the top — so it is re-read against `wire.dart` whenever a tool is
added or an argument reworded, and the count in its frontmatter and on the
connect how-to moves with it.

The diagnostics page has a heading per code,
which the messages panel links. The nodes page is generated (src/components/CLAUDE.md).
*About* is the licence, the open-source packages, including the ones that are
not ours, and what the app sends.

Two claims deliberately not made anywhere: that nothing leaves the machine
(the update check, the news and a crash report do, and it was never the
intro's fact to state — what *does* stay is said feature by feature, as the
spelling page and *What never leaves* say it of checking), and what the
interpreter is compiled to — the Python
page says a sandbox exists and where the app reports its limits, not how it
is built.

**Every fact on a page is lifted from the app's own prose**, not written
fresh — `README.md`, `CHANGELOG.md`, `docs/specs/*.md`, the per-feature
`CLAUDE.md`s, the tool descriptions in `kMcpTools`, the help strings the
Python builtins are registered with. The landing page's reason applies with
more force here: a doc that paraphrases its product describes a slightly
different one, and a reader of *documentation* will act on the difference.
When the app and a page disagree, the page is wrong. The landing page's four
things the site must not say — not open source, exact about signing, no
price, no invented numbers — apply to every page here too.

One thing the README still gets wrong and these pages do not: choice text
lives **on the node, per language**, not on the wire. The wire's caption is
an annotation for the author, and no reader sees it. And one thing no source
says outright, read off the code: a new passage is named
`<board>-<title>.loc.narr.bdl` and made beside its board.

## Versioning is wired but not switched on

`starlight-versions` is installed, the `versions` collection is declared in
`src/content.config.ts`, and the whole path has been run end to end once
against this Starlight. The plugin call in `astro.config.mjs` is commented out,
together with its import; the two are uncommented as a pair.

**It refuses an empty list** — *"At least one version of the documentation must
be defined"* — and naming a slug is not registration, it is a snapshot: the
next build **copies `src/content/docs/` into `src/content/docs/<slug>/` and
leaves it in the source tree** to be committed. Naming one today would freeze
the current placeholder set as the documentation for a shipped release and
publish it at `/1.2/`. The first slug belongs at the moment the first real
version is superseded.

That a build writes into `src/` is worth remembering on its own: it dirties the
working tree the first time a slug appears, and the file it writes is the
frozen copy, not a cache.

## llms.txt is generated, and it is in the header

`starlight-llms-txt` builds three files out of these same pages at build time
— `/llms.txt`, an index with a description and the links; `/llms-full.txt`,
every page as one file; `/llms-small.txt`, the same with the asides and the
tutorials stripped — plus one custom set, `Reference`, which is
`reference/**` alone: the node catalog, the MCP tools and the Python API,
which is what an assistant writing against the app actually wants and is
about a fifth of the whole.

**Nothing in it is a second copy.** Every one of the three is rendered from
the pages the site serves, so a page edited is these edited, and the rule
that the app's prose is the source of these pages holds one level further
down without anything being restated. The `description` and `details` in
`astro.config.mjs` are the only prose written *for* these files, and they say
the two things a model gets wrong unprompted: that the Python is a subset and
how a component attribute is read.

The app's end of this is apps/editor/lib/src/docs_links.dart in the app repository —
the table of every page the app links, and the reason **every MCP tool
description ends with a link to its own section of `reference/mcp-tools`**.
That is what makes the file worth generating: an assistant is handed a page,
not asked to crawl for one.

It also means the tool list and the page are now
checked against each other by a test over there
(apps/editor/test/docs_links_test.dart), which reads the `### \`tool_name\`` headings
off this page — so a tool added to the app and not to this page fails the
app's suite. Keep the headings spelled that way.

**The two links in the header are in `social`, which they are not.** Starlight
has one slot for a row of icon links and the alternative was overriding
`SocialIcons.astro` for two anchors — a third component frozen at the version
it was copied from, against the rule in src/components/CLAUDE.md. The costs are that they
come out with `rel="me"` on them, which is meaningless on a same-origin text
file and harmless, and that Starlight labels a social icon with an `sr-only`
span: right for the GitHub mark, not enough for two documents drawn as two
document-ish glyphs. So `chrome.css` gives those two a resting tooltip on
hover and on focus, and its content is `attr(href)` rather than a string —
the label *is* the filename, and a hand-written one that disagreed with the
link would be the only way to get this wrong.
