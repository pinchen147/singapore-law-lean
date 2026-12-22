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
| `templates.mjs`, `chart.mjs` | Turn data into HTML and the hero chart |
| `topics.mjs` | Decides which daily-life filter an Act belongs to |
| `static/` | Styles, script, mark, fonts, share picture (`node test/share.mjs` redraws it) |
| `sample/make.mjs` | Writes the sample data |
| `test/` | The tester |

## data/hero.json

Chooses the finding at the top of the home page. Every text is a map of languages, `{"en": "...", "ms": "..."}`. A missing language shows the English, marked `lang="en"`.

```jsonc
{
  "finding": "B07-01",                       // required; everything else is optional
  "sentence": {"en": "Earn one more dollar and keep"},
  "number": {"en": "S$4,792"},               // the huge number
  "after": {"en": "less."},
  "explanation": {"en": "..."},              // default: the finding's summary
  "featured": ["B05-02", "B10-01", "B08-04"], // the three below; default: highest "wow", one per kind
  "chart": {
    "title": {"en": "Change in take-home pay"},
    "plot": 3,                               // which column of a point is the height of the line; default 1
    "readouts": [                            // the live figures, any number; column 0 is the slider
      {"label": {"en": "Income"}, "column": 0, "prefix": "S$"},
      {"label": {"en": "Tax"}, "column": 1, "prefix": "S$"},
      {"label": {"en": "Change"}, "column": 3, "prefix": "S$", "signed": true}
    ],                                       // also: "suffix", "decimals"
    "scenarios": [{                          // one tab each; a single scenario shows no tabs
      "label": {"en": "The law"},
      "note": {"en": "Compared with an income of S$50,000."},
      "points": [[49000, 0, 49000, -1000], [50000, 0, 50000, 0], [50001, 4793, 45208, -4792]],
      "drop": [1, 2],                        // positions of the points on each side of the cliff
      "marks": [{"point": 1, "label": {"en": "Limit"}}],
      "start": 2                             // where the slider begins; default: just after the drop
    }]
  }
}
```

Points must be in order of column 0 and must come from Lean, because the page says so. The slider visits only these points and invents nothing between them. A readout is needed for column 0 and for the `plot` column.

- No `chart`: the card shows the finding's first two quotes, side by side with the title. This suits penalties and contradictions.
- No `number`: the finding's title becomes the headline.
- No `hero.json`: the finding with the highest `wow` is used.

## Translations

`i18n/ui.<lang>.json` holds every fixed string, with the same keys and the same `{placeholders}` as `ui.en.json`. `i18n/findings.<lang>.json` is `{"B07-01": {"title", "summary", "example", "caveat"}}`, and may also give `assumptions` as a list. Anything missing is shown in English and marked `lang="en"`. The tester fails if a translation file exists but lacks a key.

## Design

The mark is the end wall of an HDB block, with § where the block number goes. Section numbers appear on the same kind of plate. Green is for structure and links. Pink means something is lost or leads nowhere.
