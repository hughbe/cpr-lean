# Conventions for formalising a CPR Part

This project formalises the Civil Procedure Rules 1998 (England and Wales) in
Lean 4 (v4.37.0, core library only: **no Mathlib**). Read `README.md` and skim
`CPR/Part02/Time.lean`, `CPR/Part06/Service.lean` and
`CPR/Part12/DefaultJudgment.lean` for the house style before writing.

## Toolchain

```bash
export PATH="$HOME/.elan/bin:$PATH"
lake env lean CPR/PartNN/Main.lean     # type-check one file
```

**Never run `lake build`, `lake clean` or anything that writes to `.lake/`**:
several agents work in this folder at once and only the coordinator builds.
`lake env lean <file>` is read-only and safe. It can only import modules that
are already built (listed under "Existing API" below); if you need a concept
from another Part that is not built yet, define a minimal local version in
your own namespace and say so in your report.

## Files

- One folder per Part: `CPR/PartNN/` (two digits: `Part01`, `Part57A`,
  `Part63A`). Main file `CPR/PartNN/Main.lean`; split into more files only if
  it passes ~800 lines, and then each file must type-check on its own.
- Where a Part already has files (Parts 02, 06, 07, 10, 12, 15), **do not edit
  them**. Put the rest of that Part in a new file, e.g.
  `CPR/Part06/Rest.lean`, importing the existing one.
- Do not edit `CPR.lean`, `README.md`, `lakefile.toml` or any file outside
  your own Part folders. The coordinator integrates.
- Namespace `CPR.PartNN` (e.g. `namespace CPR` / `namespace Part36`).

## Content

1. Fetch the Part with `curl -s <url>` and strip the HTML (e.g. with a short
   `python3 -I` script reading the saved file), so you read the **exact rule
   text**: the WebFetch tool only returns paraphrase. Save downloads under
   your scratchpad, not in the project. The page is
   `https://www.justice.gov.uk/courts/procedure-rules/civil/rules/partNN`
   (two digits; check the index page
   `https://www.justice.gov.uk/courts/procedure-rules/civil/rules` if a URL
   fails). Rules only: practice directions are out of scope unless a rule
   cannot be read without one.
   **Cross-check against legislation.gov.uk**, which is kept current (it
   states the CPR are up to date to 14 December 2026) while justice.gov.uk
   pages can lag by years: `https://www.legislation.gov.uk/uksi/1998/3132/part/NN`
   (no leading zero; e.g. `part/57A`). Where the two differ, model the
   legislation.gov.uk text and list every difference in your report.
2. Open the file with a module docstring that has: the Part title; a table of
   **every rule in the Part** with its status: `formalised`, `partial` (say
   what is missing), `structural` (the rule only confers a discretion or
   states a duty, modelled as a type/predicate with no deeper content), or
   `omitted`/`revoked` (say why); the page's "Updated" date.
3. Cover every rule. Aim for real content wherever the rule has it:
   - **Time limits** → reuse `Part02.withinDaysAfter` / `atLeastDaysBefore` /
     `atLeastDaysAfter` and their `_long` lemmas, `Date.addMonths` for months.
   - **Conditions for a power or a step** → a `Prop` (prefer `abbrev` so it
     is decidable) over a structure of facts, e.g.
     `abbrev courtMayExtend (a : Application) : Prop := ...`.
   - **Discretions** ("the court may") → say *when the power exists*, never
     what the court will do. Model factors to be considered as a structure
     of fields with docstrings.
   - **Money thresholds, fixed sums, tables** (track limits, fixed costs,
     interest, Part 36 consequences) → computable functions on `Nat`
     (pence, or pounds where the rule uses whole pounds; say which).
   - **Lists of documents / contents requirements** → structures of `Bool`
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
   with **no errors and no warnings** (fix deprecations).

## Existing API (already built, importable)

- `CPR.Basic.Date`: `Date` (`.num : Nat` day number), `Date.ofYMD y m d`,
  `d + n`, `d - n`, `.succ`, `.pred`, `.toYMD`, `.year/.month/.day`,
  `.weekday : Weekday`, `.isWeekend`, `.addMonths n` (corresponding-date
  rule), `Date.daysInMonth`, `Date.isLeapYear`.
- `CPR.Basic.Calendar`: `Calendar` (`isBankHoliday`), `Calendar.englandWales`,
  `Calendar.noHolidays`, `cal.isBusinessDay`, `cal.nthBusinessDayAfter n d`,
  `cal.nextBusinessDayAfter d` (both `Option Date`), `Calendar.findAfter`,
  `goodFriday`, `easterSunday`, `UKPart`.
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

**Every module already built is importable.** List them with
`ls .lake/build/lib/lean/CPR/*/*.olean` and read the header docstring of any
that touch your Part, and reuse their types (e.g. `Part03.Track`,
`Part12.Claim`, `Part23` applications, `Part02.lastDayBefore_sound` in
`CPR.Part23.Main`) instead of redefining them.

## Report back

Reply with: files written; the rule-status table (counts of formalised /
partial / structural / omitted); the theorems proved (one line each); every
`Modelling choice:`; anything you could not fetch or check; and confirmation
that `lake env lean` reports no errors or warnings for each file.

## Re-check pass (Parts 1–56)

Parts 1–56 were first written from justice.gov.uk only. The re-check pass
brings them up to the legislation.gov.uk text (SI 1998/3132, current to
14 Dec 2026). For each of your Parts:

1. Fetch `https://www.legislation.gov.uk/uksi/1998/3132/part/NN` with curl
   (strip HTML; keep downloads in your own scratchpad subfolder). Note the
   "up to date with all changes known to be in force on or before" date and
   any "outstanding changes not yet made" box. Also fetch the justice.gov.uk
   page the existing file was written from (URL in its docstring, or find it
   from the rules index) so you can tell which differences are new.
2. Read every existing file for the Part. Compare rule by rule, paragraph by
   paragraph: wording, numbering, time periods, money limits, cross-references,
   rules inserted, substituted or revoked. Pay particular attention to
   amendments from 2023–2026 (e.g. S.I. 2024/…, 2025/…, 2026/97, 2026/366,
   2026/817).
3. Fix the Lean so it models the legislation.gov.uk text: update definitions,
   theorems, examples, docstrings and the rule-status table; add any rule that
   is missing; mark revoked rules. Every change gets a `Source check:` comment
   naming the rule and the amending instrument where legislation.gov.uk gives it.
4. **Keep public names and types stable** where the law allows: other Parts
   import these files. Before renaming or changing the type of a declaration,
   `grep -rn <name> CPR/` to find users. If a legally necessary change breaks a
   signature used in another Part's file, make the change in your own file and
   list every affected file and declaration in your report — do not edit
   files outside your Parts.
5. Add a short `## Source check` section to the Part's main module docstring:
   date checked (14 Dec 2026), the legislation.gov.uk currency date, and either
   "no differences of substance" or a list of what changed.
6. Every edited file must still pass `lake env lean <file>` with no errors or
   warnings. Files that import a sibling you edited can't see your edit until
   the coordinator rebuilds; if you need to check them, compile oleans into
   your own scratchpad subfolder (never `.lake/`) and use `LEAN_PATH`.

Report: per Part, the differences found (justice.gov.uk vs legislation.gov.uk),
what you changed, any theorem whose statement changed or was removed, any
cross-Part breakage to fix, and anything you could not resolve.
