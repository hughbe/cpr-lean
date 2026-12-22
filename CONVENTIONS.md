# Conventions for formalising a CPR Part

This project formalises the Civil Procedure Rules 1998 (England and Wales) in
Lean 4 (v4.37.0, core library only: no Mathlib). Read `README.md` and skim
`CPR/Part02/Time.lean`, `CPR/Part06/Service.lean` and
`CPR/Part12/DefaultJudgment.lean` for the house style before writing.

## Toolchain

```bash
export PATH="$HOME/.elan/bin:$PATH"
lake build --wfail                     # build everything; warnings are errors
lake env lean CPR/PartNN/Main.lean     # type-check one file
lake env lean scripts/CheckAxioms.lean # confirm only the standard axioms are used
```

## Files

- One folder per Part: `CPR/PartNN/` (two digits: `Part01`, `Part57A`,
  `Part63A`). Main file `CPR/PartNN/Main.lean` (Parts 2, 6, 7, 10, 12 and 15
  have named files such as `CPR/Part02/Time.lean` and no `Main.lean`); split
  into more files only if it passes ~800 lines, and then each file must
  type-check on its own.
- Every module is imported by `CPR.lean`.
- Namespace `CPR.PartNN` (e.g. `namespace CPR` / `namespace Part36`).

## Content

1. **Source.** The definitive text is legislation.gov.uk,
   `https://www.legislation.gov.uk/uksi/1998/3132/part/NN` (no leading zero;
   e.g. `part/57A`). Model that text, word for word, then compare it with the
   justice.gov.uk page
   `https://www.justice.gov.uk/courts/procedure-rules/civil/rules/partNN`
   and record every difference in a `## Source check` section. Read the
   exact text (download the page and strip the HTML), not a summary.
   Practice directions have their own files (see "Practice directions"
   below).
   Every defect recorded in the Lean must be an entry in `qa/entries.json`
   or a cosmetic line in `qa/text/b3.md`, and is cited by tag: `[QA <id>]`
   for an entry, `[QA b3-partNN]` for a cosmetic difference. Where a defect
   changes what a rule means, model the reading chosen (with a "Modelling
   choice:" docstring) and add a theorem or example showing where the
   readings part company.
2. Open the file with a module docstring that has: the Part title; a table of
   every rule in the Part with its status: `formalised`, `partial` (say
   what is missing), `structural` (the rule only confers a discretion or
   states a duty, modelled as a type/predicate with no deeper content), or
   `omitted`/`revoked` (say why); the "Source:" line, giving the
   legislation.gov.uk URL and its "up to date to" date first, then the
   justice.gov.uk URL and its "Updated" date.
3. Cover every rule. Aim for real content wherever the rule has it:
   - **Time limits**: reuse `Part02.withinDaysAfter` / `atLeastDaysBefore` /
     `atLeastDaysAfter` and their `_long` lemmas, `Date.addMonths` for months.
   - **Conditions for a power or a step**: a `Prop` (prefer `abbrev` so it
     is decidable) over a structure of facts, e.g.
     `abbrev courtMayExtend (a : Application) : Prop := ...`.
   - **Discretions** ("the court may"): say *when the power exists*, never
     what the court will do. Model factors to be considered as a structure
     of fields with docstrings.
   - **Money thresholds, fixed sums, tables** (track limits, fixed costs,
     interest, Part 36 consequences): computable functions on `Nat`
     (pence, or pounds where the rule uses whole pounds; say which).
   - **Lists of documents / contents requirements**: structures of `Bool`
     fields and a `complete` predicate.
4. Prove things. At least a few theorems per substantial Part that a lawyer
   would recognise as true consequences of the rules (e.g. "a late
   application without X can never succeed", "the claimant's costs
   consequences under r 36.17(4) are at least those under ...",
   "a claim of £Y is allocated to the small claims track"). Add `example`s
   checked by `decide` for any worked examples the rule prints, and a few of
   your own with real dates.
5. Paraphrase the rule text in docstrings; quote only short phrases where the
   exact words matter. Cite rule numbers everywhere (`r 36.17(4)(b)`).
6. Where the rule is ambiguous or silent and you have to choose a reading,
   say so in a docstring beginning `Modelling choice:`.
7. No `sorry`, no `native_decide`, no new `axiom`. The file must type-check
   with no errors and no warnings (fix deprecations).

## Practice directions

Practice directions follow the rules above, with these differences.

- **Files.** One file per practice direction: `CPR/PD/PDNNX.lean`, with the
  number in two digits (`PD02A`, `PD23A`, `PD51ZB`, `PD57AD`). A practice
  direction without a number takes a name from its subject
  (`PDInsolvency`, `PDPreActionConduct`). Split into a folder
  (`CPR/PD/PD27B/Main.lean` and others) only past ~800 lines. Namespace
  `CPR.PDNNX` (e.g. `namespace CPR` / `namespace PD23A`). Import the Parts
  the practice direction supplements and reuse their types.
- **Source.** Practice directions are not published on legislation.gov.uk.
  The text is the justice.gov.uk page; the "Source:" line gives its URL and
  its "Updated" date. The rules a practice direction cites are read from
  legislation.gov.uk (through the Part's Lean file, or the rule's page).
- **Table.** The module docstring's table lists every paragraph (or group of
  paragraphs) with its status, as for rules.
- **Source check.** There is no second text to compare against. The
  `## Source check` section records instead: cross-references to rules or
  paragraphs that do not exist or say something else; references to revoked
  rules, renamed courts or repealed Acts; conflicts with the rules; slips
  in the text; and contents tables that do not match the body. Each is a
  `qa/entries.json` entry for the Committee (groups `rules`, `anomalies` or
  `contents`; `"src": "pd"` for quoted practice-direction text). Problems
  with the website itself (broken links, pages marked "Private:", two pages
  for one practice direction) are Ministry of Justice entries (group
  `justice`, category `B2`). An entry's `part` is the Part the practice
  direction supplements (`"Part 23"`), or a short name for one that
  supplements no Part (`"Insolvency PD"`). Its `ref` starts with the
  practice direction (`"PD 23A para 9.4"`). An "Updated" date older than
  the text it sits above is not an entry, because the footers are known
  not to show how current a page is.
- **Content.** Paragraphs that say what a party "should" do are duties
  without a sanction; model them as fields or predicates like any other
  requirement. Model forms, time limits, money sums and lists of contents as
  for rules. `CPR/PD/PD23A.lean` is a worked example.

## Shared API

- `CPR.Basic.Date`: `Date` (`.num : Nat` day number), `Date.ofYMD y m d`,
  `d + n`, `d - n`, `.succ`, `.pred`, `.toYMD`, `.year/.month/.day`,
  `.weekday : Weekday`, `.isWeekend`, `.addMonths n` (corresponding-date
  rule), `.lastDayOfMonthsBeginning n` ("*n* months beginning with" a day),
  `Date.daysInMonth`, `Date.isLeapYear`.
- `CPR.Basic.Calendar`: `Calendar` (`isBankHoliday`), `Calendar.englandWales`,
  `Calendar.noHolidays`, `cal.isBusinessDay`, `cal.nthBusinessDayAfter n d`,
  `cal.nextBusinessDayAfter d` (both `Option Date`), `Calendar.findAfter`,
  `goodFriday`, `easterSunday`, `UKPart`.
- `CPR.Basic.Track`: `Track` (`smallClaims`, `fast`, `intermediate`,
  `multi`; r 26.1(2)) with `Track.rank`; `Band` (`one`–`four`; r 26.14)
  with `Band.toNat`, `Band.all`.
- `CPR.ClosedMaterial`: the closed material procedure rules common to
  Parts 76, 79, 80, 82 and 88 (special advocate, notice to the Attorney
  General, closed filings, consideration of objections, judgments).
- `CPR.Part02.Time` (`CPR.Part02`): `counts`, `clearDays`, `withinDaysAfter`,
  `atLeastDaysBefore`, `atLeastDaysAfter` (+ `_long` lemmas for n > 5),
  `lastDayWithin`, `lastDayBefore`, `earliestDayAfter`,
  `inTimeAtCourtOffice`, `TimeLimit`, `LimitSource`.
- `CPR.Part06.Service` (`CPR.Part06`): `Instant`, `Instant.at d h m`,
  `cutOff`, `Method`, `deemedServiceOther`, `deemedServiceClaimForm`,
  `findAfter_ge`.
- `CPR.Part07.ClaimForm` (`CPR.Part07`): `lastDayForStep`, `stepInTime`,
  `lastDayOutOfJurisdiction`, `Particulars` (`.withClaimForm` /
  `.servedLater d`), `particularsInTime`, `ExtensionApplication`.
- `CPR.Part10.Acknowledgment` (`CPR.Part10`): `periodStart`, `deadline`.
- `CPR.Part15.Defence` (`CPR.Part15`): `particularsServed`, `period`,
  `Extension`, `deadline`.
- `CPR.Part12.DefaultJudgment` (`CPR.Part12`): `Exclusions`, `Bars`, `Claim`
  (with `aosDeadline`, `defenceDeadline`, `mayObtainDefaultJudgment`).

Reuse these and the types of other Parts (e.g. `CPR.Track`,
`Part12.Claim`, `Part23.lastDayBefore_sound`) instead of redefining them.
