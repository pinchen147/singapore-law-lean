# How the parts fit together

One objective: check every Singapore Act in the collection with Lean, and show the results at singapore-law-lean.pinchen.me in five languages.

| Path | Holds | Written by |
|---|---|---|
| `findings/*.json`, `cases/*.lean` | Surprising results, and their proofs | readers and sceptics |
| `scripts/`, `acts/` | The reference checker, and generated Lean for every Act | structure |
| `data/acts.json` | One row per Act | structure |
| `data/amendments.json` | Acts passed 2022 to 2026 that change each Act | amendments |
| `i18n/glossary.json` | Agreed legal terms in five languages | glossary |
| `i18n/ui.<lang>.json` | Every fixed string on the site | site (English), translators |
| `i18n/findings.<lang>.json` | Title, summary, example and caveat of each finding, by id | translators |
| `site/` | Builder, styles, scripts and hosting config | site |

Languages: `en` at `/`, then `zh-hans` (Singapore usage), `zh-hant`, `ms`, `ta`, each at `/<lang>/`.

## data/acts.json

`[{"id":"income-tax-act","name":"Income Tax Act 1947","edition":"2020 Revised Edition","sections":0,"refs":0,"broken":[{"where":"section-010","cites":"...","quote":"..."}],"lean":"acts/IncomeTaxAct.lean"}]`

## data/amendments.json

`{"income-tax-act":[{"act":"2022/001-...","name":"...","sections":["10","14"],"repeals":false}]}`

## data/findings.json (built from findings/*.verified.json, only those that hold)

`[{"id":"B07-01","kind":"cliff","title":"","summary":"","example":"","caveat":"","provisions":[{"act":"","file":"","label":"","quote":""}],"assumptions":[],"current":"unchanged since 2021","lean":"B07_01","theorems":["name: meaning"],"wow":4}]`

## Rules for wording

- Say "Lean proved this follows from the words under these assumptions", never "all of Singapore law is proven".
- Say what is not covered: subsidiary legislation, case law, and Acts whose text we could not get.
- The main text is the law on 31 December 2021. Acts passed from 2022 to 2026 are separate and are checked for changes.
- Statute text is © Government of Singapore, from the eGazette, and is always quoted in English.
- Not legal advice, not affiliated with the Government, not reviewed by a lawyer.
