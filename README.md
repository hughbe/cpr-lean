# The Civil Procedure Rules in Lean 4

A formalisation of the Civil Procedure Rules 1998 (England and Wales) in
Lean 4 (v4.37.0), using only Lean's core library (no Mathlib). Its purpose is
quality assurance of the rules: writing each rule as a checked definition shows
where the text has a drafting slip, a stale reference or an odd result. The
findings are in the QA note, published at
<https://hughbe.github.io/cpr-lean/> from [site/index.html](site/index.html).

## Build and check

```bash
lake build --wfail                       # build everything; warnings are errors
lake env lean scripts/CheckAxioms.lean   # every declaration uses only the standard axioms
```

CI runs both on pushes to `main` and on pull requests.

## Coverage

- Every Part, 1–89, including 57A and 63A. Part 43 does not exist (revoked in 2013).
  Part 78 is revoked; only its saving provision is modelled.
- The practice directions listed in the civil rules index on justice.gov.uk
  on 18 December 2026, in 134 files and folders under `CPR/PD/`. The two
  Part 36 practice-direction pages share one file. Not modelled:
  - the practice directions the index lists as omitted, revoked or expired
    (PD 8C, 10, 12, 14, 21, 23B, 24, 25A, 25B, 51A, 51M, 51O, 51P, 51S, 51U,
    51V, 51W, 51X, 51Z, 68, 74B, 78 and 81);
  - three that the index lists by title but whose provisions have expired
    (PD 51Y, 51ZA and 55C), and PD 51I, which the Part 51 page links and the
    index does not list;
  - three unnumbered practice directions that the index lists and that have
    no file under `CPR/PD/`: Directors Disqualification Proceedings;
    Devolution Issues and Crown Office Applications in Wales; and Application
    for a Warrant under the Competition Act 1998 or Part 1 of the Digital
    Markets, Competition and Consumers Act 2024.
- 298 Lean files under `CPR/`, about 146,000 lines: 144 files (80,000 lines)
  for the rules and 154 files (66,000 lines) for the practice directions.
- 3,536 theorems and 2,589 worked examples, all checked by the Lean kernel.
- No `sorry`, no `native_decide`, no new axioms. All 96,685 declarations
  were checked: they use only Lean's three standard axioms (`propext`,
  `Classical.choice`, `Quot.sound`).
- Each Part's main file opens with a table listing every rule in the Part and
  its status: formalised, partial, structural (a discretion or a
  practice-direction pointer with nothing to compute) or omitted/revoked.
  Each practice direction's file has the same kind of table, by paragraph.

## Sources

Every Part follows the official text on legislation.gov.uk (SI 1998/3132,
up to date to 14 Dec 2026; a few Parts to 10–13 Dec), compared word for word
with the justice.gov.uk rules pages. The header of each Part's main file
records where justice.gov.uk differs, in most Parts under a `## Source check`
heading.

The justice.gov.uk pages are not reliable as the current text: some still
print rules revoked years ago, and the "Updated" footer dates do not show how
current a page is.

Practice directions are not published on legislation.gov.uk, so each file
under `CPR/PD/` follows the justice.gov.uk page as served on 18 December
2026. The file's header records the page's "Updated" date and the rules and
statutes the practice direction relies on, as read on legislation.gov.uk.

## Findings

The QA note, [site/index.html](site/index.html), lists every defect found, in
three groups:

- **for the Civil Procedure Rule Committee:** anomalies in effect, drafting
  slips, stale references and out-of-date contents tables in the official text;
- **for The National Archives:** places where legislation.gov.uk does not
  reflect the instruments as made;
- **for the Ministry of Justice:** places where the justice.gov.uk pages
  differ from the official text.

Each entry quotes the text with the suggested change marked in it (words to
omit struck through, words to insert underlined), says what is wrong, rates
confidence and, where the model shows the point, names the Lean definition or
theorem. The page can be searched, filtered by Part and printed.

The Lean and the note are tied together by tags. Where a Lean docstring
models or records a point in an entry, it cites the entry's id as
`[QA r26-9-10-b]`; the cosmetic justice.gov.uk differences for a Part are
cited as `[QA b3-part26]`. `qa/check.py` fails unless every entry is tagged
in at least one Lean file, every tag names an entry or a Part with cosmetic
differences listed, and every Lean file an entry names carries its tag.

The page is generated from `qa/entries.json` (one record per entry),
`qa/text/` (the introduction and annexes), `qa/parts.json` (the Part titles)
and `qa/template.html`. Each entry also links to the line of the Lean
declaration it names, so the page changes when a cited Lean file changes.
After changing any of them:

```bash
python3 qa/check.py   # fields, markup, Lean pointers and [QA …] tags
python3 qa/build.py   # writes site/index.html
```

CI fails if `site/index.html` is out of date. Each push to `main` that
changes `qa/` or `site/` republishes the page to GitHub Pages
(`.github/workflows/pages.yml`).

## Layout

| Folder | Content |
|---|---|
| `CPR/Basic/` | Dates, calendar-month arithmetic (*Dodds v Walker*), Easter, England & Wales bank holidays, business days; the four tracks (r 26.1(2)) and the complexity bands (r 26.14) |
| `CPR/ClosedMaterial.lean` | The closed material procedure rules stated in the same terms in Parts 76, 79, 80, 82 and 88 |
| `CPR/PD/` | One file per practice direction, named by number (`PD23A.lean`) or, for the unnumbered ones, by subject (`PDPreActionConduct.lean`). Long ones are folders (`PD27B/`, `PD47/`, `PD51R/`, `PDInsolvency/` and others) |
| `CPR/PartNN/` | One folder per Part. Usually `Main.lean` (Parts 2, 6, 7, 10, 12 and 15 have named files and no `Main.lean`); long Parts are split by Section (e.g. `Part36/{Main,Acceptance,Consequences,FixedCosts}`, `Part45/{Main,Commencement,Protocols,Tracks,NoiseInducedHearingLoss,Disbursements}`) |
| `CPR/Examples.lean` | The worked examples printed in r 2.8, plus timelines that cross Christmas, Easter and the end of February |
| `CPR.lean` | Imports everything |
| `CONVENTIONS.md` | House rules followed by every Part |
| `scripts/CheckAxioms.lean` | The axiom check run by CI |
| `qa/` | Source of the QA note: entries, text, Part titles, template, and the check and build scripts |
| `site/index.html` | The QA note (generated) |

Parts are linked by import, not by copying. For example:

- Part 55 possession claims get "no default judgment" from Part 12's exclusions.
- Part 54's time limits are tied to r 2.11 variation by agreement.
- Part 87 habeas corpus appeals use Part 52's permission rules (r 52.3(1)(a)(ii)).
- Part 82 closed-material notices bar default judgment through Part 12.

## Examples of what is proved

**Time and service**
- For periods over 5 days, the r 2.8 counting phrases reduce to plain date arithmetic.
- Deemed service never comes before the act of service; a claim form is deemed served at least two days after the r 7.5(1) step.

**Defence and default judgment**
- A defendant who acknowledges and defends in time can never suffer default judgment.
- A defence filed before judgment, even a late one, blocks default judgment.

**Costs**
- On the same bill, indemnity-basis costs are never less than standard-basis costs.
- Under QOCS, the enforceable amount never exceeds damages + interest + costs recovered, and is 0 if nothing was recovered.

**Judicial review and appeals**
- A judicial review claim filed after grounds + 3 months is out of time, however prompt the claimant was and whatever the parties agreed.
- A totally-without-merit refusal cannot be renewed.
- An appeal is allowed only if the decision was wrong, or unjust because of a serious irregularity.
- Reopening an appeal requires all three r 52.30 conditions.

**Fixed costs, Part 45**
- In Table 12, after issue, a lower complexity band can pay more than a higher one when damages are below £3,615. At £1,000, B(1) is £2,168 in band 1 against £1,645 in band 2. The threshold is exact.
- A fast-track claim can recover slightly more than an intermediate-track claim on the same facts (band 4, £100,000 of damages: £17,684 against £17,601 before issue, and £50,510 against £50,493 at trial with 3 extra defendants).

**Specialist proceedings**
- In Parts 76, 79, 80 and 88, closed material is served on nobody but the special advocate. In all five closed-material Parts (76, 79, 80, 82, 88), it cannot be relied on at a hearing unless a special advocate has been appointed.
- In contempt, a committal application missing any of the 13 always-mandatory r 81.4(2) statements is defective.

## Modelling choices and points to review

Every reading the text does not settle is marked `Modelling choice:` in the
source; there are about 810 (`grep -rn "Modelling choice" CPR`). The main ones:

**Readings and conventions**
- **Months:** when the later month has no matching day, the period ends on the last day of that month (*Dodds v Walker*).
- **"Within *n* days of":** read throughout as "within *n* days after".
- **"*n* months beginning with" a day:** the period ends the day before the corresponding date; where there is none, on the last day of the later month (12 months beginning with 29 Feb 2028 end on 28 Feb 2029). One shared definition, `Date.lastDayOfMonthsBeginning`, is used everywhere.
- **Fixed-costs figures:** Part 45 uses the PD 45 figures in force since April 2024; they had not been uprated as of 14 Dec 2026.

**Points to review**
- **Small claims mediation:** compulsory referral comes from the PD 51ZE pilot (22 May 2024 to 6 April 2027), not from an amendment to r 26.6. Both are modelled.
- **Arbitration time limits (Part 62):** s 70(3) Arbitration Act 1996 is modelled in both texts. The text depends on when the arbitral proceedings commenced (Arbitration Act 2025 s 17(4)): before 1 August 2025, time runs only from the award or from notification of the result of an arbitral appeal or review; from that date, from any of the s 70(3A) dates.
- **Bank holidays:** only England and Wales holidays are modelled, for
  1999–2029. The dates for 2021–2029 agree with the gov.uk bank holiday list
  as read on 15 December 2026 (Good Friday, which that list includes, is
  excluded separately under r 6.2(b)). The special days for 1999–2020 are
  listed by hand and were not compared with a published list.

## Out of scope

Pre-action protocols, the forms, and the substantive statutes the rules and
practice directions refer to. The annex to PD 51R (the affordability formula)
is published as a separate document and is not modelled.

The exception is where a rule cannot be applied without a statute. The
figures needed are then modelled and labelled as "statutory context".
Examples:

- Taking Control of Goods Regulations 2013 reg 6, with 14 clear days' notice from 1 May 2026;
- the remand limits in Sch 1 to the Anti-social Behaviour, Crime and Policing Act 2014;
- s 14 Contempt of Court Act 1981;
- s 70(3A) Arbitration Act 1996.
