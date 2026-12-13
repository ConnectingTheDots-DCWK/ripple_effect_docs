---
title: World pages, charts and timelines
description: Why a world page is a folder of languages like a passage, why its details are a file of their own and its sections are named by anchors, why charts and timelines draw only there, why a figure is a preset, and why a campaign carries no pages yet.
---

A story happens somewhere. The places, the peoples and the histories behind it are the author's notes about the world, and a **world page** is the kind of file that holds them. It is Markdown, like a passage or a note, and it is the one place in a project where a chart or a timeline is drawn.

## A page is a passage's folder

A world page is a folder named `*.loc.wiki.bdl`, holding one `<locale>.md` per language and a `touch.json`:

```
world/places/elsenmar.loc.wiki.bdl/
  en-US.md
  it-IT.md
  touch.json
```

That is exactly the layout of a passage, and on purpose. A world page is read by the readers of every language the story ships in, so it is translated, and one day it will be voiced where the story is voiced. A passage was already the answer to *one document, many languages*, with the marks a translator works from, so a page reuses it whole rather than inventing a second answer. Everything [Passages and translations](/explanation/passages-and-translations/) says about the folder holds for a page: a language is a `<locale>.md` for a known locale id, a translation older than its source is marked on its language chip, switching a language on gives every page an empty file for it, and clearing a language away offers to delete its words from every page too.

The simpler design, one `.wiki.md` file, lost on exactly that point: a page in several languages would then be several files the app had to pair by name, or one file with every language in it, and both would be a second design for a solved problem.

What differs from a passage is the editor. A page has no reading-time bar, because that paces a scene read aloud and a page is somewhere to look things up. It has a table of contents instead, beside the editor, because looking things up is what a page is for. And nothing on a board points at a page: a Narration card never offers one.

## A page's details are a file of their own

Some of what an author knows about a page is not prose: what kind of thing it is, the other names it goes by, how much it matters, when it is set and when what it says is true. Those are kept in a `page.json` in the page's folder, beside its languages, rather than as front matter at the top of the Markdown.

Front matter would put them in every language file. A page in four languages would then hold four copies of the same facts, a translator would be handed keys to translate that must not be, and two copies that drifted apart would need a rule for which one wins. A page is one document in several languages, and what is true of it in every language belongs once, beside them. The prose files stay plain Markdown that any editor opens.

**Labels are the author's, not kinds the app ships.** A world has the categories its story needs, places and factions in one, ships and stars in another, and a fixed list would fit nobody's. So a label is a name and a colour made once for the whole project, like an issue label on a code host, and a page names it by an id that never changes, so renaming a label touches no page. Labels are not translated yet; a name is the author's working vocabulary rather than something a reader sees.

## A section is named by its anchor

A page can be true for a long time while a section of it is true for less, such as a reign inside a city's history. That section needs a name the page's details can use, and its heading is no good for that: the heading is translated, so *The reign of Torygg* and *Il regno di Torygg* are the same section with two different titles, and a title changes whenever the author rewords it.

So a section that needs a name gets an **anchor**, `{#the-reign}`, at the end of its heading, and the anchor is the same in every language. It is the author's text, written in the file where a translator can see it and copy it across, rather than a mapping the app keeps somewhere else that could silently stop matching. The editor draws it as a chip and never shows it in the preview, because it is a name and not words. A language that lacks an anchor a period uses is said in Messages against that language, which is exactly the file a translator has to fix.

## Figures draw in a page and nowhere else

A fenced block whose language is `chart` or `timeline` is a **figure**: its body is JSON, and a world page's preview draws it. In a note or a passage the same block is the ordinary code block it would be in any other Markdown viewer, and Messages says, under *Figures*, that it would draw in a world page.

Charts in passages would put pictures in the middle of the story that no player draws, since a figure is the editor's and never the engine's. Charts in plain notes would leave two kinds of document that both look like world pages, and an author unsure which to use. One home for them answers both.

## A figure is a preset

A chart picks a kind, bar, line, pie or radar, and gives its data. A timeline picks a layout, a list, alternating sides or across the page, and gives its moments. **Nothing about the look is the author's**: there is no key for a colour, a size, a font, an axis range or a legend position. That is the decision rather than a first version short of features. A figure is read next to the author's prose, in whichever theme the reader picked, at high contrast or under a colour-vision mode, and a colour chosen on one monitor in one theme fails somewhere else. The series wear the same colours as the routes a trace draws, which already hold up in every one of those modes, and a legend always names each series, so no chart carries its meaning in colour alone.

The reader of a figure is strict. An unknown key is refused by name, because a reader that tolerated one would draw `"lables"` as a chart with no categories and say nothing. A count of values that does not match the labels, or a pie with two series, is refused at the key, in the preview and in Messages. Strictness costs nothing later: a future version that adds a key raises the figure's `version`, and an older app refuses that first.

A timeline's `when` is text, never a date. A world keeps its own calendar, *Year 312 of the Salt* or *the third winter after the flood*, and a date type would decide on the author's behalf which calendar that is. So the moments are drawn in the order they are written, and nothing sorts them.

## Figures are static

A figure is a note about the world, and its numbers do not move during play. A world's numbers that do change, the gold in a treasury or the size of an army, are the story's state, and that is what [console variables](/explanation/console-variables/) and [entities](/explanation/components-and-entities/) are for. A chart that read the story's state would be a second state system inside a page.

## A campaign carries no pages yet

A world page is indexed, found by Find in project, renamed with its references and carried by a project export. **The compiler skips it**: a compiled campaign contains no pages, and the pictures a page shows are not carried into one either. A wiki the player reads during play would have to decide whether a page is unlocked by the story, how it is navigated and what a player draws it with, and that is a change to the campaign format worth making on purpose rather than in passing.

## Related

- [How to write a world page](/how-to/write-a-world-page/): make a page, find your way round it, and build a chart or a timeline.
- [Charts and timelines](/reference/charts-and-timelines/): every key of the two figure formats, and what is refused.
- [Project files and the .ripple folder](/reference/project-files/#world-pages): the folder on disk.
- [How to add, switch off or change a project's languages](/how-to/manage-languages/): what a language change does to every page.
