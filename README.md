# The Civil Procedure Rules in Lean 4

A formalisation of the Civil Procedure Rules 1998 (England and Wales) in
Lean 4 (v4.37.0), using only Lean's core library (no Mathlib).

```bash
lake build
lake env lean scripts/CheckAxioms.lean   # every declaration uses only the standard axioms
```

CI runs both on every push and pull request, with warnings treated as errors.

## At a glance

- **Every Part, 1–89**, including 57A and 63A. Part 43 does not exist (revoked in 2013).
  Part 78 is revoked; only its saving provision is modelled.
- 142 Lean files, about 73,000 lines.
- **2,182 theorems and 1,331 dated worked examples**, all checked by the Lean kernel.
- **No `sorry`, no `native_decide`, no new axioms.** All 49,757 declarations
  were checked: they use only Lean's three standard axioms (`propext`,
  `Classical.choice`, `Quot.sound`).
- Each Part's main file opens with a table listing every rule in the Part and
  its status: formalised, partial, structural (a discretion or a
  practice-direction pointer with nothing to compute) or omitted/revoked.

## Sources

Every Part follows the official text on **legislation.gov.uk** (SI 1998/3132,
up to date to 14 Dec 2026; a few Parts to 10–13 Dec). Parts 57–89 were written
from it; Parts 1–56 were written from justice.gov.uk and then re-checked
against legislation.gov.uk word for word, with the Lean corrected wherever the
two differed. Each re-checked file has a `## Source check` section and
`Source check:` comments. [PROGRESS.md](PROGRESS.md) logs every change.

The justice.gov.uk pages are not reliable as the current text: some still
print rules revoked years ago, and the "Updated" footer dates do not show how
current a page is.

## QA note for the Rule Committee

[CPR-QA-Note.md](CPR-QA-Note.md) collects every problem the formalisation
found, in three groups:

- **for the Civil Procedure Rule Committee:** anomalies in effect, drafting
  slips, stale references and out-of-date contents tables in the official text;
- **for The National Archives:** places where legislation.gov.uk misapplies an
  amendment;
- **for justice.gov.uk:** where its pages differ from the official text.

Each entry quotes the text, gives the amending instrument, rates confidence and
points to the Lean definition or theorem that shows the point. The per-range
working files are in [qa/](qa/).

Where a rule cannot be applied without a statute or practice direction, the
figures needed are modelled and labelled as "statutory context". Examples:

- the PD 45 fixed-costs tables;
- PD 47's £75,000 limit for provisional assessment;
- Taking Control of Goods Regulations 2013 reg 6, with 14 clear days' notice from 1 May 2026;
- the remand limits in Sch 1 to the Anti-social Behaviour, Crime and Policing Act 2014;
- s 14 Contempt of Court Act 1981;
- s 70(3A) Arbitration Act 1996.

## Layout

| Folder | Content |
|---|---|
| `CPR/Basic/` | Dates, calendar-month arithmetic (*Dodds v Walker*), Easter, England & Wales bank holidays, business days |
| `CPR/PartNN/` | One folder per Part. Usually `Main.lean`; long Parts are split by Section (e.g. `Part36/{Main,Acceptance,Consequences,FixedCosts}`, `Part45/{Main,Commencement,Protocols,Tracks,NoiseInducedHearingLoss,Disbursements}`) |
| `CPR/Examples.lean` | The worked examples printed in r 2.8, plus timelines that cross Christmas, Easter and leap years |
| `CPR.lean` | Imports everything |
| `CONVENTIONS.md` | House rules followed by every Part |
| `PROGRESS.md` | Per-Part notes: theorems, modelling choices, source differences, open questions |

Parts are linked by import, not by copying. For example:

- Part 55 possession claims get "no default judgment" from Part 12's exclusions.
- Part 54's time limits are tied to r 2.11 variation by agreement.
- Part 87 habeas corpus appeals use Part 52's permission rules.
- Part 82 closed-material notices bar default judgment through Part 12.

## A sample of results

**Time and service**
- For periods over 5 days, the r 2.8 counting phrases reduce to plain date arithmetic.
- Deemed service never comes before the act of service.

**Defence and default judgment**
- A defendant who acknowledges and defends in time can never suffer default judgment.
- A defence filed before judgment, even a late one, blocks default judgment.

**Costs**
- On the same bill, indemnity-basis costs are never less than standard-basis costs.
- Under QOCS, the enforceable amount never exceeds damages + interest + costs recovered, and is 0 if nothing was recovered.

**Judicial review and appeals**
- A judicial review claim filed after grounds + 3 months is out of time, however prompt the claimant was and whatever the parties agreed.
- A totally-without-merit refusal can't be renewed.
- An appeal is allowed only if the decision was wrong, or unjust because of a serious irregularity.
- Reopening an appeal requires all three r 52.30 conditions.

**Fixed costs, Part 45 (findings worth a lawyer's eye)**
- In Table 12, after issue, a lower complexity band can pay more than a higher one when damages are below £3,615. At £1,000, B(1) is £2,168 in band 1 against £1,645 in band 2. The threshold is exact.
- A fast-track claim can recover slightly more than an intermediate-track claim on the same facts (band 4, £100k, 3 extra defendants).

**Specialist proceedings**
- In every closed-material Part (76, 79, 80, 82, 88), closed material goes only to the special advocate, and nothing can be relied on without one.
- In contempt, a committal application missing any of the 13 always-mandatory r 81.4(2) statements is defective.

## Modelling choices and points to review

Every reading the text doesn't settle is marked `Modelling choice:` in the
source; there are several hundred. The ones most worth a lawyer's review are
collected in [PROGRESS.md](PROGRESS.md). Highlights:

**Readings and conventions**
- **Months:** when the later month has no matching day, the period ends on the last day of that month (*Dodds v Walker*).
- **"Within *n* days of":** read throughout as "within *n* days after".
- **"*n* months beginning with" a day:** the period ends the day before the corresponding date; where there is none, on the last day of the later month (12 months beginning with 29 Feb 2028 end on 28 Feb 2029). One shared definition, `Date.lastDayOfMonthsBeginning`, is used everywhere. Parts 54, 55, 75 and 83 previously ended such periods one day early.
- **Fixed-costs figures:** Part 45 uses the PD 45 figures in force since April 2024; they had not been uprated as of 14 Dec 2026.

**Open questions**
- **Problems in the rules themselves** (drafting slips, stale references, odd results) are now in [CPR-QA-Note.md](CPR-QA-Note.md).
- **Small claims mediation:** compulsory referral comes from the PD 51ZE pilot (22 May 2024 to 6 April 2027), not from an amendment to r 26.6. Both are modelled.
- **Known gaps in the model:**
  - Part 62: only the amended s 70(3)–(3A) Arbitration Act 1996 is modelled; arbitral proceedings commenced before 1 August 2025 keep the old 28-day rule (Arbitration Act 2025 s 17(4)).
  - Part 78: the saved Part 78 includes rr 78.5A and 78.5B (S.I. 2017/889), which `allRules` does not list.
- **Unverified dates:**
  - one-off bank holidays (hand-listed for 1999–2023);
  - only England and Wales holidays are modelled.

## Known duplication to tidy

Parts written in parallel couldn't import each other, so some local stand-ins
remain. All are listed in PROGRESS.md. The main ones:

- `Part38.Qocs` should be replaced by `Part44.QOCS.Case`. It is wrong beyond the simple case: it applies the cap per order instead of across all orders.
- The Part 36 stand-ins in Parts 45 and 47 should use the real Part 36 modules.
- Part 59 repeats Part 58's timetable.
- The closed-material types are duplicated across Parts 76, 79, 80, 82 and 88.
- The local complexity `Band` and track types should be merged into Part 26.

## Out of scope

Practice directions (except where a rule can't be applied without them),
pre-action protocols, and the substantive statutes the rules refer to.
