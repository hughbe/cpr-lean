# QA findings — brief and entry format

Purpose: the user is QA-ing the CPR to flag issues to the Civil Procedure Rule
Committee. **legislation.gov.uk (SI 1998/3132) is the definitive text.**
justice.gov.uk is a secondary publication. Every finding must be verified
against a fresh fetch of the legislation.gov.uk text, with exact quotes.

## What to collect, for each Part in your range

1. Read the Part's Lean files: the module docstring (rule-status table,
   `## Source check` section), every `Source check:` comment, and every
   `Modelling choice:` docstring that mentions a slip, garble, misprint,
   stale or wrong cross-reference, odd result, or a difference between sources.
   Also read the Part's section of PROGRESS.md.
2. Fetch the Part from `https://www.legislation.gov.uk/uksi/1998/3132/part/NN`
   and from justice.gov.uk (find the URL from the rules index
   https://www.justice.gov.uk/courts/procedure-rules/civil/rules if the
   short URL 404s). Use curl, strip HTML, keep downloads in your own
   scratchpad subfolder. Record the legislation.gov.uk currency date and the
   justice.gov.uk footer date.
3. Confirm or reject each candidate finding against the fetched text. Also
   run your own word-level diff of the two texts to catch anything the
   Lean files missed.

## Categories

- **A1 Drafting slip in the official text** — wrong paragraph/rule reference,
  missing word, duplicated word, wrong lettering, typo, garbled sentence.
- **A2 Stale reference in the official text** — repealed/renamed Act or body,
  old rule numbering, superseded PD, provision that no longer exists.
- **A3 Anomaly in effect** — the text, read as written, produces a result that
  looks unintended (give the worked example and the Lean theorem/example if any).
- **A4 legislation.gov.uk editorial issue** — contents-table heading wrong,
  annotation mislabelled, etc. (for The National Archives, not the Committee).
- **B1 justice.gov.uk out of date** — shows superseded text, omits an amendment,
  or prints revoked text.
- **B2 justice.gov.uk error** — text that never was the law (misprint, garble,
  dropped words, wrong number).
- **B3 justice.gov.uk cosmetic** — punctuation, footnote markers run into text,
  heading formatting, numbering a single paragraph "(1)". Summarise these in one
  line per Part; no full entry needed.

Only put an item in A1–A3 if the problem is in the **legislation.gov.uk** text.
If an earlier note blamed the rules but the problem is only on justice.gov.uk,
it belongs in B, and say so.

## Entry format (A1–A4, B1–B2)

```
### r 52.11(3) — cross-reference to a test in r 52.6(2)
- **Category:** A1
- **Official text** (legislation.gov.uk, current to 14 Dec 2026): "…exact words…"
- **justice.gov.uk** (footer "Updated: …"): "…exact words…"  ← B items, or A items where it differs
- **History:** S.I. ….  (amending instrument and in-force date where shown)
- **Issue:** one or two plain sentences.
- **Suggested fix:** (A1–A3 only) e.g. read "rule 52.6(1)".
- **Lean:** `CPR/Part52/JudicialReview.lean` — `decl_name` (if the model shows it)
- **Confidence:** high / medium (say why if medium)
```

Keep quotes to the words needed (usually under 40). Write your findings to
`qa/PartsXX-YY.md` (your range), ordered by Part and rule, A items first
within each Part, then B, then a one-line B3 summary. Start the file with the
range, the date checked, and a table: Part | legislation.gov.uk currency |
justice.gov.uk footer date | # A items | # B items.

Do not edit any Lean file, README.md, PROGRESS.md or other agents' qa files.
