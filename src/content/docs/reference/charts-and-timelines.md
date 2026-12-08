---
title: Charts and timelines
description: The two figure formats a world page draws, key by key — a chart and a timeline — with their limits, what is refused, and where a figure is drawn.
---

A **figure** is a fenced block whose language is `chart` or `timeline`. Its lines are read as one JSON object. Only a [world page](/explanation/world-pages-and-figures/) draws one; in a note or a passage it is shown as code, and Messages says so under *Figures*.

## Rules for both

| Rule | |
| --- | --- |
| Body | One JSON object, on the lines between the opening and the closing fence. |
| `version` | Required integer, read before any other key. Missing is refused. One above what this build knows was written by a newer version and is refused as such. |
| Keys | Every key in the tables below is the whole list. A key not listed is refused, by name. |
| Look | No key sets a colour, a size, a font, an axis range, a legend position or an animation. The theme draws every figure. |
| Engine | A figure is the editor's. A compiled campaign carries no world pages, so it carries no figures. |
| Export | A project export carries the block as written. |

## Chart

```` ```chart ````, version 1.

```json
{
  "version": 1,
  "type": "bar",
  "title": "Harvests, Year 312",
  "unit": "tonnes",
  "labels": ["Elsenmar", "Varga", "Fenn"],
  "series": [
    { "name": "Wheat", "values": [120, 90, 40] },
    { "name": "Barley", "values": [60, 75, 30] }
  ]
}
```

| Key | Type | | |
| --- | --- | --- | --- |
| `version` | integer | required | `1`. |
| `type` | string | required | `bar`, `line`, `pie` or `radar`. |
| `labels` | array of string | required | The categories, in order: the bars, the points along a line, the slices, the radar's spokes. At least one; at least three for `radar`; at most eight for `pie`. |
| `series` | array of object | required | At least one and at most eight; exactly one for `pie`. |
| `series[].name` | string | required | Named in the legend. |
| `series[].values` | array of number | required | One per label, in the labels' order. For `pie`, each at least zero and their sum above zero. |
| `title` | string | optional | One line over the chart. |
| `unit` | string | optional | What the values count, written on the value axis. Ignored by `pie`. |

### Chart types

| `type` | Draws | Several series |
| --- | --- | --- |
| `bar` | How much, per label | Grouped bars |
| `line` | How a value moved across labels read in order | One line each |
| `pie` | How a whole divides | Refused: a pie has one series |
| `radar` | How things compare across the same qualities | One shape each |

Series *n* wears the *n*th colour of the set the traced routes use, in whichever theme and colour-vision mode the reader picked.

## Timeline

```` ```timeline ````, version 1.

```json
{
  "version": 1,
  "preset": "alternating",
  "title": "The Age of Salt",
  "entries": [
    { "when": "Year 0", "title": "Elsenmar is founded", "body": "On the *salt flats*, by the Varga exiles." },
    { "when": "Year 212", "title": "The Grey Plague" },
    { "when": "Year 312", "title": "The harvest that failed" }
  ]
}
```

| Key | Type | | |
| --- | --- | --- | --- |
| `version` | integer | required | `1`. |
| `preset` | string | required | `list`, `alternating` or `horizontal`. |
| `entries` | array of object | required | At least one, drawn in the order written. Nothing sorts them. |
| `entries[].when` | string | required | When it happened, in the world's own calendar. Text, never parsed as a date. |
| `entries[].title` | string | required | What happened, in one line. |
| `entries[].body` | string | optional | More, as inline Markdown: emphasis, code, a link. No heading, list, picture or fenced block. |
| `title` | string | optional | One line over the timeline. |

### Presets

| `preset` | Layout |
| --- | --- |
| `list` | Down the page, the line at the left, each entry beside it. |
| `alternating` | Down the page, the line in the middle, entries on either side in turn. |
| `horizontal` | Across, one entry per stop, scrolling sideways when wider than the pane. |

## When a figure cannot be drawn

| Case | In the preview | In Messages, under *Figures* |
| --- | --- | --- |
| The body does not read: not JSON, a missing or unknown key, a wrong count, a limit above | "This block cannot be drawn", and what is refused and where, such as `expected 3 values, one per label, found 2 (at series[1].values)` | A caution: "A block on line N of *file* cannot be drawn" |
| `version` is above what this build knows | "Made by a newer Ripple Effect — update to see this block" | A problem: "A block on line N of *file* was made by a newer version" |
| The block is in a note or a passage | The block, as code | A caution: "A figure on line N of *file* is shown as code" |

A page is named in Messages with its language, as `<page>/<locale>.md`. Messages is updated when a document is opened or saved, not as you type; the preview is updated as you type. Figure messages have no code.

## Related

- [How to write a world page](/how-to/write-a-world-page/): build a chart or a timeline with the editor's dialogs, or by hand.
- [World pages, charts and timelines](/explanation/world-pages-and-figures/): why a figure is a preset, and why it draws only in a page.
- [Project files and the .ripple folder](/reference/project-files/#world-pages): a world page on disk.
