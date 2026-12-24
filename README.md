# singapore-law-lean

[![Lean build](https://github.com/pinchen147/singapore-law-lean/actions/workflows/lean.yml/badge.svg?branch=main)](https://github.com/pinchen147/singapore-law-lean/actions/workflows/lean.yml)

What happens if you follow Singapore law word for word?

I formalized Singapore's Constitution and 551 more of its laws in [Lean 4](https://lean-lang.org), a program that checks proofs. For every law, Lean holds its sections and the sections they point to. For 314 surprising results, it also holds the logic of the rule.

Read the results at **[singapore-law-lean.pinchen.me](https://singapore-law-lean.pinchen.me)**, in English, 简体中文, 繁體中文, Bahasa Melayu and தமிழ்.

| | |
|---|---|
| Laws | 552 |
| Cross-references checked | 117,945, of which 29 are broken, in 12 laws |
| Surprising results | 344, of which 314 have a Lean proof |

## Some of them

- Selling a candy cigarette can mean up to 3 years in jail for a first offence. Selling a child a real one can only mean a fine. [`B12_01.lean`](cases/B12_01.lean)
- The wildlife trade law says "export" does not include "re-export", then defines "re-export" as a kind of "export". Send abroad something that was imported before, and no answer fits both. [`B31_01.lean`](cases/B31_01.lean)
- Unlicensed district cooling is banned, but the service is defined as something sold "by a licensee". [`B24_13.lean`](cases/B24_13.lean)
- Marrying cancels your CPF nomination, even if you nominated the person you marry. [`B05_04.lean`](cases/B05_04.lean)

## What a proof does and does not show

Lean proves that a result follows from the words, under the conditions listed with each finding. It cannot tell you whether I read the law correctly, or what a court would decide. Section 9A of the Interpretation Act tells judges to read a law for its purpose. I take the words literally, to see where they lead.

- **The main text is the law on 31 December 2021**, in the 2020 Revised Edition. Acts passed from 2022 to 2026 were checked for changes to each finding.
- **Not covered:** regulations, court decisions, and Acts I could not get or have not added yet. At least 23 more Acts are missing.
- **A result is not a mistake.** Many are deliberate. Each page says what a lawyer would answer.
- No lawyer has reviewed this. It is not legal advice, and it is not affiliated with the Government of Singapore.

## Where things are

| Path | Holds |
|---|---|
| `acts/` | One Lean file for each law: its sections and its cross-references |
| `cases/` | The proofs behind the findings |
| `findings/` | Every candidate, including those I rejected, with the reason |
| `data/` | What the site is built from |
| `i18n/` | Text in five languages |
| `site/` | The website |

## Check it

Install [elan](https://github.com/leanprover/elan), then:

```sh
./check.sh cases/*.lean    # no errors, no shortcuts, standard axioms only
scripts/check_acts.sh      # the structure and cross-references of every law
```

GitHub runs both on every change, and replays every proof through Lean's kernel: [latest builds](https://github.com/pinchen147/singapore-law-lean/actions/workflows/lean.yml).

## Found a mistake?

[Open an issue](https://github.com/pinchen147/singapore-law-lean/issues/new) or send a pull request. Give the finding's number, such as B12-01, and the section of the law that shows the mistake.

## Licence

Code, proofs and notes: [MIT](LICENSE). Statute text is © Government of Singapore, taken from the [eGazette](https://www.egazette.gov.sg). Readers may check that website for the latest e-Gazettes.
