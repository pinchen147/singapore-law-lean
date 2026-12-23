# The website

A static site for singapore-law-lean.pinchen.me, built with Node 22 or later. The site itself has no dependencies; `axe-core` is used only by the tester.

```sh
cd site
node build.mjs             # live data: data/*.json, cases/*.lean, i18n/*.json -> site/out
node build.mjs --sample    # made-up data from site/sample, with a SAMPLE banner and noindex
npm ci && npm test         # sample build, every page in every language, in headless Chrome
node test/run.mjs --real   # the same crawl on the live data and translations; run before each release
npx wrangler deploy        # publishes site/out, so run a live build first, never --sample
```

`npm test -- --quick` opens one set of pages per language. `--shots DIR` saves screenshots. Set `CHROME` if Chrome is somewhere unusual.

A missing or empty data file leaves its section with a short "not published yet" note. A file with broken JSON stops the build.

## Files

| File | Does |
|---|---|
| `build.mjs` | Reads data, writes files |
| `templates.mjs` | Turns data into HTML |
| `chart.mjs`, `diagram.mjs` | The graphics at the top of the home page and on finding pages |
| `stage.mjs`, `scenes.mjs`, `ink.mjs` | The six pictures on the home page: the panel under each, the drawings, and the drawing helpers |
| `topics.mjs` | Decides which daily-life filter an Act belongs to |
| `static/` | Styles, script, mark, fonts, share picture (`node test/share.mjs` redraws it) |
| `sample/make.mjs` | Writes the sample data |
| `test/` | The tester |

## The pages

The home page is one research page: the graphics, then Findings, References, Coverage and Method, browsed in place. A row of section names stays at the top while reading. The rest are one page for each finding, one for each Act, and `/references/`, which lists every reference whose target we did not find. The home page holds only the faults and fetches the others from there when a reader asks for them.

"What is Lean?" is a popup on every page. It explains one proof, that an odd number plus an odd number is even, from `cases/Explainer.lean`, which also records Lean refusing the false claim. Without JavaScript the button is a link to Method, which says the same in text.

A finding or a reference on the home page opens in a dialog (`#reader`) and the list behind it stays where it was. The address becomes the finding's own, so Back closes the dialog and a copied link opens the full page. The dialog shows the `.detail` part of that page, so both have the same single column. Without JavaScript, and with Ctrl, Cmd or the middle button, the rows are ordinary links.

Each graphic has a tile under the picture: `tile.<finding>` in `i18n/ui.*.json` says what you do, and what it can cost comes from the finding's own numbers. The Act and section above a headline are `cite` in `data/hero.json`.

## data/hero.json

The findings that take turns at the top of the home page. Every text is a map of languages, `{"en": "...", "ms": "..."}`. A missing language shows the English, marked `lang="en"`.

```jsonc
{
  "slides": [{
    "finding": "B01-01",                     // required; everything else is optional
    "sentence": {"en": "At S$1,000 a day, work one more day in Singapore and pay"},
    "number": {"en": "S$9,150"},             // the amount; without it, the finding's title is the headline
    "after": {"en": "in tax."},
    "explanation": {"en": "..."},            // kept with the data, not shown: the dialog has the finding's own text
    "chart": {}                              // or "diagram": {} with a "compare": {}, or neither
  }]
}
```

A slide on its own, without the `slides` list, also works. One slide has no controls. A slide whose finding is not in `data/findings.json` is left out. With no slides at all, the finding with the highest `wow` is shown.

The right side of a slide is one of the cards below. The finding's own page shows the full card. On the home page, the six findings in `scenes.mjs` have a picture instead, and under it the same panel every time: two things side by side with their numbers, why they differ, and the condition. The numbers come from `hero.json`, the words from `scene.*` in `i18n/ui.*.json`. A picture is drawn as it ends up; `static/stage.css` plays how it got there, once and again on a click, and not at all with reduced motion. Any other finding shows its full card.

**The numbers come from Lean.** After changing a rule, a wage or a tab, run `LEAN_BIN=... node hero.mjs`. It fills in every `points` list and every `states` table from `cases/<finding>.lean` and `cases/Hero_<finding>.lean`, and stops if the two files disagree. `node hero.mjs --check` changes nothing and fails if a number differs; `node test/run.mjs --real` runs it.

**`chart`**, for a cliff:

```jsonc
{
  "title": {"en": "Change in take-home pay"},
  "plot": 3,                                 // which column of a point is the height of the line; default 1
  "readouts": [                              // the live figures, any number; column 0 is the slider
    {"label": {"en": "Income"}, "column": 0, "prefix": "S$"},
    {"label": {"en": "Tax"}, "column": 1, "prefix": "S$", "loss": true}, // red above zero
    {"label": {"en": "Change"}, "column": 3, "prefix": "S$", "signed": true}
  ],                                         // also: "suffix", "decimals"
  "own_scale": true,                         // each tab gets its own scale; default: one shared scale
  "strip": {"label": {"en": "Days taxed"}, "column": 4}, // a cell for each day, red up to this column
  "scenarios": [{                            // one tab each; a single scenario shows no tabs
    "label": {"en": "The law"},
    "note": {"en": "Compared with an income of S$50,000."},
    "points": [[49000, 0, 49000, -1000], [50000, 0, 50000, 0], [50001, 4793, 45208, -4792]],
    "drop": [1, 2],                          // positions of the points on each side of the cliff
    "marks": [{"point": 2, "label": {"en": "S$50,001:"}}], // names a point; put it after the drop to name the amount; 12 characters at most
    "start": 2                               // where the slider begins; default: just after the drop
  }]
}
```

Points must be in order of column 0 and must come from Lean, because the page says so. The slider visits only these points and invents nothing between them. A readout is needed for column 0 and for the `plot` column.

**`diagram`**, for a choice or a count that flips the outcome. Give it `choices` or a `stepper`, not both.

```jsonc
{
  "title": {"en": "Who is the kidney for?"},
  "choices": [{                              // one or two rows of pictures
    "label": {"en": "Who is the kidney for?"}, "start": "buyer",
    "moves": "kidney",                       // optional: a kidney that moves to the chosen figure
    "options": [{"value": "buyer", "label": {"en": "Yourself"}, "art": "self"}]
  }],                                        // art: self, child, spouse, friend, person, real, candy
  "stepper": {"label": {"en": "Eggs"}, "add": {"en": "Add an egg"}, "remove": {"en": "Take one out"},
              "art": "egg", "start": 30, "min": 0, "max": 40, "columns": 10, "tray": 30}, // art: egg, letter
  "safe": {"en": "Allowed"}, "bad": {"en": "An offence"},
  "verdicts": {"real,adult": {"en": "..."}}, // optional: other words for one state
  "note": {"en": "..."},
  "states": {"buyer": {"bad": false, "jail": 12, "fine": 10000}} // written by hero.mjs; jail in months
}
```

A state's key is the count, or the chosen values joined with commas. Every setting a reader can reach needs a state, and the first must be on the safe side. The tester checks both. Pictures are in `diagram.mjs`.

**`compare`**, the picture shown instead of a diagram when JavaScript is off (or on its own): 2 to 4 bars, drawn to scale.

```jsonc
{
  "title": {"en": "Longest jail term"}, "unit": {"en": "years in jail"},
  "rows": [{"label": {"en": "For yourself"}, "value": 1, "display": {"en": "1 year"}},
           {"label": {"en": "For your child"}, "value": 10, "display": {"en": "10 years"}, "loss": true}],
  "note": {"en": ""}
}
```

**Neither**: the finding's first two quotes.

The slides change every 7 seconds (`data-every` in `templates.mjs`). The row of small drawings below the picture opens one directly. They wait while the pointer or keyboard focus is on them or the tab is hidden, stop for good once the reader uses any control, and never move by themselves with reduced motion. All slides share one grid cell, so the hero is as tall as its tallest slide. One very long slide therefore adds space to all of them, most of all on phones.

## data/commencement.json

When each newer Act started, by Act id. "Is it still the law?" answers first (yes, changed, not started, or we could not tell), then lists each newer Act the finding quotes with its date and source. Many Acts start in stages, so `parts` gives each finding the sections it uses, each with its own date and Gazette notice. A date of `null` means not started, and a date after `checked` is shown as "Starts on". `start.mjs` reads this. Run `python3 scripts/dates_test.py` after any change: it fails if a finding and this file disagree. Only sources marked `official` are linked. The others say "We saw this in a search result but did not open the official page."

## The look

Every colour, font and corner radius is a variable in `static/theme.css`. The icon and the share picture take theirs from there too; run `node test/share.mjs` to redraw the picture after a change. There is no dark theme.

## Translations

`i18n/ui.<lang>.json` holds every fixed string, with the same keys and the same `{placeholders}` as `ui.en.json`. `i18n/findings.<lang>.json` is `{"B07-01": {"title", "summary", "example", "caveat"}}`, and may also give `assumptions` as a list. Anything missing is shown in English and marked `lang="en"`. The tester fails if a translation file exists but lacks a key.

## Design

White paper, one ink, one grey, one red. Red means one thing: the reader crossed the line, or a reference leads nowhere. Headings and quoted law are in the serif, everything else in Anek. Drawings are ink lines of one weight. The mark is the § of the headline typeface, white on red; `favicon.svg`, `mark.svg`, `touch-icon.png` and `MARK` in `templates.mjs` share its shape.
