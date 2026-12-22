import CPR.Part03.Main

/-!
# CPR Part 45, Sections VI and VII: fixed recoverable costs in the fast track and the intermediate track

Sources:
* Rules: <https://www.legislation.gov.uk/uksi/1998/3132/part/45> (up to date to 14 December 2026),
  compared with
  <https://www.justice.gov.uk/courts/procedure-rules/civil/rules/part45-fixed-costs>
  (page "Updated: Saturday, 6 April 2024"): no difference of substance in
  Sections VI–VII; see the Source check in `CPR/Part45/Main.lean`.
* Tables: Practice Direction 45 – Tables of Fixed Costs (2024),
  <https://www.justice.gov.uk/courts/procedure-rules/civil/rules/part45-fixed-costs/practice-direction-45-fixed-costs>,
  page "Updated: Thursday, 28 March 2024" (Tables 1, 12, 13 and 14
  match the page as served on 14 Dec 2026, cell by cell). The rules cannot be read without
  the tables (r 45.1(3), (7)(c)), so the tables are in scope.

The rule-status table for the whole Part is in `CPR/Part45/Main.lean`. This
file type-checks on its own (it imports only `CPR.Part03.Main`) and covers:

| Rule / table | Status here |
|---|---|
| r 45.6(2)–(3) | formalised: the "value of the claim" used for a defendant's costs |
| r 45.8, Table 1 | formalised: pre-action and interim applications |
| r 45.43 | formalised: scope of Section VI |
| r 45.44 | formalised: only Table 12 costs plus Section IX disbursements |
| r 45.45, Table 12 | formalised: every cell, including the percentage components and the late-settlement advocacy fees |
| r 45.46, Table 13 | formalised |
| r 45.47 | formalised: the additional £150 |
| r 45.48 | partial: costs on a preliminary issue and on conclusion; para (4) (sums on account) not modelled |
| r 45.49 | formalised: scope of Section VII |
| r 45.50, Table 14 | formalised: every cell (S1–S16), the S1 cap, the S2/S7/S14 conditions |
| r 45.51 | partial: costs on a preliminary issue and on conclusion; para (6) (sums on account) not modelled |

**Money is in pence** throughout (`Nat`), because several cells involve
percentages and Tables 1, 13 and 14 interact with pence amounts elsewhere.
`pounds n` is `n * 100`, so a cell printed "£2,168" is written `pounds 2168`.

Modelling choice (rounding): a percentage of the damages is computed in
pence and rounded **down** to the whole penny (`x * rate / 100`). The tables
are silent on rounding; the effect is at most 1p per percentage term.

Modelling choice (damages): every damages argument is in pence and is the
"damages" of r 45.45(1)(a) / r 45.50(2)(b) (agreed or awarded; including,
for a non-money claim, the deemed sums computed by `ftDeemedDamages` /
`itDeemedDamages`). Interest and costs are not damages.

## Results on the tables (all proved below)

* Table 12 is monotone in **stage** and in **damages** for every band.
* Table 12 is monotone in **band** at the pre-issue stage A for all damages,
  but **not** at the issued stages: with damages under £3,615 a band 1 claim
  recovers more at stage B(1) than a band 2 claim (the band 1 figures are flat
  sums), and with damages under £1,030 and one defendant a band 3 claim
  recovers more at stage B(1) than a band 4 claim. From damages of £3,615 the
  table is monotone in band at every stage (the bound is sharp).
* Table 14 is monotone in band, stage and damages.
* Intermediate track trial costs (S8) are at least the fast track trial costs
  (stage C) for the same band and damages up to £100,000 with one defendant,
  but not with several defendants in band 4 (counterexample at £100,000 with
  3 extra defendants). The intermediate track advocacy fee for day 1 (S10)
  exceeds every fast track trial advocacy fee.

## Points in the official text

* [QA r45-43-r45-49] r 45.43(1) applies Section VI to "any claim which
  would normally be or is allocated to the fast track", and r 45.49(1)
  applies Section VII to "any claim which would normally be or is
  allocated to the intermediate track"; each paragraph (2) disapplies the
  Section where the other "applies". For a claim whose normal track is one
  of the two and whose allocated track is the other, the text is
  consistent with either Section applying, but not both
  (`sections_VI_VII_two_answers`; modelling choice at `sectionVIApplies`).
* [QA pd45-table12] Table 12 band 1 gives flat sums after issue, so below
  £3,615 damages a band 2 claim settling at B(1) recovers less than a band
  1 claim (`table12_band1_exceeds_band2`, `table12_band_crossovers`), and
  below £1,030 band 4 recovers less than band 3 at B(1) with one defendant
  (`table12_band3_exceeds_band4`).
* [QA pd45-tables12-14] In band 4 at high damages the fast track figures
  can exceed the intermediate track figures (`ft_A_can_exceed_it_S1`,
  `ft_trial_can_exceed_it_trial`).
* [QA r45-50-4] r 45.50(4) letters the sub-limbs of (a) as "(b)" and "(c)"
  and the final condition as "(d)" (`itSpecialistStageAllowed`).
* [QA r45-51-1-a-2-c] r 45.51(1)(a) and (2)(c) say "stages S8 and 9"; the
  trial advocacy fees S10 and S11 are named nowhere in r 45.51(1)–(2)
  (`itCostsAfterPreliminaryIssue`, `prelimTrialFeesAsPrinted`).
* [QA pd45-table1-row-a] PD 45 Table 1 row A reads "complexity bands 1, 2
  of 3 of Table 12" (`table1`).
-/

namespace CPR
namespace Part45
namespace Tracks

open Date Part02

/-! ## Money helpers -/

/-- `pounds n` is £`n` in pence. -/
def pounds (n : Nat) : Nat := n * 100

/-- `rate`% of `x`, rounded down to the penny. -/
def pctOf (rate x : Nat) : Nat := x * rate / 100

/-- `rate`‰ of `x` (for 17.5% and 12.5%), rounded down to the penny. -/
def permilleOf (rate x : Nat) : Nat := x * rate / 1000

/-! ## Complexity bands (r 26.14, as used by Tables 12 and 14)

The complexity bands 1–4 of Tables 12 and 14 are `CPR.Band`
(`CPR/Basic/Track.lean`): by r 26.14(3) the band to which a claim is assigned
determines the costs allowed under Table 12 or Table 14. Which claims fall in
which band (rr 26.14–26.16 and Tables 1 and 2) is a Part 26 matter; here the
band is an input. -/

/-! ## r 45.43–45.44: scope of Section VI

r 45.43(1): Section VI applies to any claim which would normally be or is
allocated to the fast track; (2) not where Section IV, VII or VIII applies.
r 45.44: while the claim is allocated to none of the small claims,
intermediate or multi-track, the only costs allowed are Table 12 plus the
Section IX disbursements. (Exclusions in r 45.1(4)–(6), residential
property and protected parties, are in `Main.lean`.) -/

/-- The facts deciding which fixed-costs Section governs a claim. -/
structure ScopeFacts where
  /-- The claim would normally be or is allocated to the fast track. -/
  fastTrackClaim : Bool
  /-- The claim would normally be or is allocated to the intermediate track. -/
  intermediateTrackClaim : Bool
  /-- Section IV applies (Stage 3 Procedure under the RTA or EL/PL Protocol). -/
  sectionIV : Bool
  /-- Section VIII applies (noise induced hearing loss). -/
  sectionVIII : Bool
  /-- The track to which the claim is currently allocated, if any. -/
  allocatedTo : Option Track
  deriving DecidableEq, Repr

/-- r 45.43: Section VI applies.

[QA r45-43-r45-49] Modelling choice: r 45.43(2) says Section VI does not apply where Section VII
applies, and r 45.49(2) says Section VII does not apply where Section VI
applies. For a claim that "would normally be" allocated to one of the two
tracks but "is" allocated to the other, each of rr 45.43(1) and 45.49(1) is
met and each paragraph (2) points to the other Section, so the text does not
say which Section governs. The two input flags are therefore meant to be set
so that at most one is true (the track that governs the claim, as decided
under Part 26 and r 45.14(1)); if both are set, neither Section is treated
as applying. -/
abbrev sectionVIApplies (f : ScopeFacts) : Prop :=
  f.fastTrackClaim = true ∧ f.sectionIV = false ∧ f.sectionVIII = false
    ∧ f.intermediateTrackClaim = false

/-- r 45.49: Section VII applies. The same modelling choice as for
`sectionVIApplies` governs a claim for which both track flags are set. -/
abbrev sectionVIIApplies (f : ScopeFacts) : Prop :=
  f.intermediateTrackClaim = true ∧ f.sectionIV = false ∧ f.sectionVIII = false
    ∧ f.fastTrackClaim = false

/-- r 45.44: Table 12 governs while the claim is allocated to none of the
small claims, intermediate or multi-track. -/
abbrev table12Governs (f : ScopeFacts) : Prop :=
  sectionVIApplies f ∧ f.allocatedTo ≠ some .smallClaims
    ∧ f.allocatedTo ≠ some .intermediate ∧ f.allocatedTo ≠ some .multi

/-- r 45.50(1): Table 14 governs while the claim is not allocated to the
multi-track. -/
abbrev table14Governs (f : ScopeFacts) : Prop :=
  sectionVIIApplies f ∧ f.allocatedTo ≠ some .multi

/-- r 45.43(2), r 45.49(2): Sections VI and VII never both apply. -/
theorem sections_VI_VII_exclusive (f : ScopeFacts) :
    ¬ (sectionVIApplies f ∧ sectionVIIApplies f) := by
  intro ⟨⟨h1, _⟩, ⟨_, _, _, h2⟩⟩
  rw [h1] at h2
  exact Bool.noConfusion h2

/-- [QA r45-43-r45-49] r 45.43(1) (and, with the intermediate track,
r 45.49(1)) read literally: the claim "would normally be or is allocated"
to the track. -/
abbrev scopeParagraph1 (track normal : Track) (allocated : Option Track) : Prop :=
  normal = track ∨ allocated = some track

/-- [QA r45-43-r45-49] An answer (`vi`: Section VI applies; `vii`: Section
VII applies) is consistent with rr 45.43 and 45.49, where Sections IV and
VIII are not in play, if each Section applies exactly when its paragraph (1)
is met (`p1VI`, `p1VII`) and the other Section does not apply
(paragraph (2)). -/
def consistentAnswer (p1VI p1VII vi vii : Bool) : Bool :=
  (vi == (p1VI && !vii)) && (vii == (p1VII && !vi))

/-- [QA r45-43-r45-49] A £20,000 money claim whose normal track is the fast
track (r 26.9(5)–(6)) but which the court allocates to the intermediate
track (r 26.9(9)) meets both paragraphs (1). -/
theorem both_scope_paragraphs_met :
    scopeParagraph1 .fast .fast (some .intermediate) ∧
      scopeParagraph1 .intermediate .fast (some .intermediate) := by decide

/-- [QA r45-43-r45-49] Where both paragraphs (1) are met, the two rules are
consistent with Section VI alone applying and with Section VII alone
applying, and with no other answer: the text does not say which. -/
theorem sections_VI_VII_two_answers :
    consistentAnswer true true true false = true ∧
      consistentAnswer true true false true = true ∧
      consistentAnswer true true true true = false ∧
      consistentAnswer true true false false = false := by decide

/-- [QA r45-43-r45-49] With both track flags set, the model treats neither
Section as applying, so neither Table 12 nor Table 14 governs. -/
example : ¬ table12Governs ⟨true, true, false, false, some .intermediate⟩ ∧
    ¬ table14Governs ⟨true, true, false, false, some .intermediate⟩ := by decide

/-! ## Table 12 (r 45.44, r 45.45): the fast track -/

/-- The stages of Table 12. By r 45.45(1)(b) the figures for stages A to C
are cumulative totals; stage D (trial advocacy fees) is separate
(r 45.45(1)(c)). -/
inductive FTStage
  /-- A: the parties settle before the claimant issues proceedings under Part 7. -/
  | A
  /-- B(1): on or after issue, before allocation under Part 26. -/
  | B1
  /-- B(2): on or after allocation, before listing for trial. -/
  | B2
  /-- B(3): on or after listing for trial, before trial. -/
  | B3
  /-- C: the claim is disposed of at trial. -/
  | C
  deriving DecidableEq, Repr

/-- The order of the Table 12 stages. -/
def FTStage.toNat : FTStage → Nat
  | .A => 0
  | .B1 => 1
  | .B2 => 2
  | .B3 => 3
  | .C => 4

/-- **Table 12, stage A** (settlement before issue), in pence, for band `b`,
damages `d` (pence) and `e` extra defendants.

As printed:

| | Band 1 | Band 2 | Band 3 | Band 4 |
|---|---|---|---|---|
| A(1) d ≤ £5,000 | Nil | greater of £681 or £124 + 20% d | £1,136 + 17.5% d | in each case £2,684 + 15% d + £526 per extra defendant |
| A(2) £5,000 < d ≤ £10,000 | Nil | £1,342 + 15% of d over £5,000 | £2,271 + 12.5% of d over £5,000 | (same) |
| A(3) d > £10,000 | £599 | £2,374 + 10% of d over £10,000 | £3,097 + 10% of d over £10,000 | (same) |
-/
def table12A (b : Band) (d e : Nat) : Nat :=
  match b with
  | .one =>
    if d ≤ pounds 5000 then 0
    else if d ≤ pounds 10000 then 0
    else pounds 599
  | .two =>
    if d ≤ pounds 5000 then max (pounds 681) (pounds 124 + pctOf 20 d)
    else if d ≤ pounds 10000 then pounds 1342 + pctOf 15 (d - pounds 5000)
    else pounds 2374 + pctOf 10 (d - pounds 10000)
  | .three =>
    if d ≤ pounds 5000 then pounds 1136 + permilleOf 175 d
    else if d ≤ pounds 10000 then pounds 2271 + permilleOf 125 (d - pounds 5000)
    else pounds 3097 + pctOf 10 (d - pounds 10000)
  | .four => pounds 2684 + pctOf 15 d + pounds 526 * e

/-- **Table 12, stages B and C** (proceedings issued under Part 7), in pence.

| | Band 1 | Band 2 | Band 3 | Band 4 |
|---|---|---|---|---|
| B(1) issued, not allocated | £2,168 | £1,445 + 20% d | £3,303 + 20% d | £3,097 + 40% d + £785 per extra defendant |
| B(2) allocated, not listed | £2,581 | £2,374 + 20% d | £4,129 + 25% d | £6,607 + 40% d + £785 per extra defendant |
| B(3) listed, before trial | £3,923 | £3,303 + 20% d | £5,265 + 30% d | £8,155 + 40% d + £785 per extra defendant |
| C disposed of at trial | £3,923 | £3,303 + 20% d | £5,265 + 30% d | £8,155 + 40% d + £785 per extra defendant |

(At stage C the damages are "agreed or awarded".) -/
def table12Issued (s : FTStage) (b : Band) (d e : Nat) : Nat :=
  match s, b with
  | .A, _ => 0
  | .B1, .one => pounds 2168
  | .B1, .two => pounds 1445 + pctOf 20 d
  | .B1, .three => pounds 3303 + pctOf 20 d
  | .B1, .four => pounds 3097 + pctOf 40 d + pounds 785 * e
  | .B2, .one => pounds 2581
  | .B2, .two => pounds 2374 + pctOf 20 d
  | .B2, .three => pounds 4129 + pctOf 25 d
  | .B2, .four => pounds 6607 + pctOf 40 d + pounds 785 * e
  | .B3, .one => pounds 3923
  | .B3, .two => pounds 3303 + pctOf 20 d
  | .B3, .three => pounds 5265 + pctOf 30 d
  | .B3, .four => pounds 8155 + pctOf 40 d + pounds 785 * e
  | .C, .one => pounds 3923
  | .C, .two => pounds 3303 + pctOf 20 d
  | .C, .three => pounds 5265 + pctOf 30 d
  | .C, .four => pounds 8155 + pctOf 40 d + pounds 785 * e

/-- **Table 12, stages A–C**: the cumulative fixed costs (r 45.45(1)(b)) for
stage `s`, band `b`, damages `d` (pence), `e` extra defendants. -/
def table12 (s : FTStage) (b : Band) (d e : Nat) : Nat :=
  match s with
  | .A => table12A b d e
  | _ => table12Issued s b d e

/-- **Table 12, stage D: trial advocacy fees**, in pence, by band and the
value of the claim `v` (pence).

| value of the claim | Bands 1–3 | Band 4 |
|---|---|---|
| D(1) ≤ £3,000 | £619 | £1,652 |
| D(2) £3,000 < v ≤ £10,000 | £877 | £1,652 |
| D(3) £10,000 < v ≤ £15,000 | £1,342 | £2,168 |
| D(4) v > £15,000 | £2,168 | £2,994 |

Modelling choice: D uses "the value of the claim", not "damages"; it is a
separate input. -/
def table12D (b : Band) (v : Nat) : Nat :=
  match b with
  | .four =>
    if v ≤ pounds 3000 then pounds 1652
    else if v ≤ pounds 10000 then pounds 1652
    else if v ≤ pounds 15000 then pounds 2168
    else pounds 2994
  | _ =>
    if v ≤ pounds 3000 then pounds 619
    else if v ≤ pounds 10000 then pounds 877
    else if v ≤ pounds 15000 then pounds 1342
    else pounds 2168

/-! ### Late settlement: Table 12 D(5)–(6) and Table 14 S16

PD 45 says that in counting the days "rule 2.8(2) shall not apply" and that
the fee is computed by reference to printed examples. In those examples a
trial on Monday 23 October is settled "not more than 1 day before" if it is
settled on or after the preceding Friday, and "more than 1 day, but not more
than 2 days" before if settled on the Thursday.

Modelling choice: the number of days before trial of a settlement or
removal on day `s` is the number of **business days** (r 6.2) `x` with
`s ≤ x < trial`. So the weekend before a Monday trial counts 0 days, the
Friday counts 1 day, and settlement on the day of trial counts 0 days.
The examples below reproduce every printed example in PD 45 on the 2023
calendar (the year in which 23 October is a Monday). Whether a bank holiday counts is not
settled by the examples; the model excludes bank holidays because the
weekend is excluded. -/

/-- Business days `x` with `s ≤ x < trial`. -/
def daysBeforeTrial (cal : Calendar) (s trial : Date) : Nat :=
  ((List.range (trial.num - s.num)).filter (fun i => cal.isBusinessDay (s + i))).length

/-- How late a listed claim was settled or removed from the list. -/
inductive Lateness
  /-- On the day of trial or not more than 1 day before: 100% of the fee. -/
  | withinOneDay
  /-- More than 1 day but not more than the second limit (2 days in
  Table 12, 5 days in Table 14): 75% of the fee. -/
  | withinSecondLimit
  /-- Earlier: no advocacy fee. -/
  | earlier
  deriving DecidableEq, Repr

/-- Classify a settlement date against the trial date, with `limit` = 2
(Table 12 D(6)) or 5 (Table 14 S16(b)). -/
def lateness (cal : Calendar) (limit : Nat) (s trial : Date) : Lateness :=
  if s.num > trial.num then .earlier  -- not a pre-trial settlement at all
  else
    let n := daysBeforeTrial cal s trial
    if n ≤ 1 then .withinOneDay
    else if n ≤ limit then .withinSecondLimit
    else .earlier

/-- The percentage of the advocacy fee payable for a given lateness. -/
def Lateness.percent : Lateness → Nat
  | .withinOneDay => 100
  | .withinSecondLimit => 75
  | .earlier => 0

/-- **Table 12 D(5)–(6)**: the advocacy fee where a listed claim is removed
from the list or settled late: 100% of the applicable trial advocacy fee on
the day or not more than 1 day before; 75% more than 1 but not more than 2
days before. -/
def table12LateFee (cal : Calendar) (b : Band) (v : Nat) (s trial : Date) : Nat :=
  pctOf (lateness cal 2 s trial).percent (table12D b v)

section PD45Examples
open Calendar

private def oct2023 (d : Nat) : Date := Date.ofYMD 2023 10 d

/-- PD 45 Table 12 example (1): trial Monday 23 October; settled on Friday
20 October, Saturday 21 or Sunday 22: "not more than 1 day before". -/
example : lateness englandWales 2 (oct2023 20) (oct2023 23) = .withinOneDay := by decide
example : lateness englandWales 2 (oct2023 21) (oct2023 23) = .withinOneDay := by decide
example : lateness englandWales 2 (oct2023 22) (oct2023 23) = .withinOneDay := by decide
/-- Settlement on the day of trial is also 100%. -/
example : lateness englandWales 2 (oct2023 23) (oct2023 23) = .withinOneDay := by decide

/-- PD 45 Table 12 example (2): trial Thursday 26 October; removal on
Wednesday 25 October is "not more than 1 day before". -/
example : lateness englandWales 2 (oct2023 25) (oct2023 26) = .withinOneDay := by decide

/-- PD 45 Table 12 example (3)(a): trial Monday 23 October; settlement on
Thursday 19 October is "more than 1 day, but not more than 2 days". -/
example : lateness englandWales 2 (oct2023 19) (oct2023 23) = .withinSecondLimit := by decide
/-- ... and on Wednesday 18 October it is earlier: no advocacy fee. -/
example : lateness englandWales 2 (oct2023 18) (oct2023 23) = .earlier := by decide

/-- PD 45 Table 12 example (3)(b): trial Thursday 26 October; settlement on
Tuesday 24 October is "more than 1 day, but not more than 2 days". -/
example : lateness englandWales 2 (oct2023 24) (oct2023 26) = .withinSecondLimit := by decide
example : lateness englandWales 2 (oct2023 23) (oct2023 26) = .earlier := by decide

/-- PD 45 Table 14 example (1): trial Monday 23 October; settlement on or
after Friday 20 October: "not more than 1 day". -/
example : lateness englandWales 5 (oct2023 20) (oct2023 23) = .withinOneDay := by decide

/-- PD 45 Table 14 example (2): trial Friday 27 October; settlement "on or
after Friday 20 October, but before Thursday 26 October" is "more than 1
day, but not more than 5 days". The examples cover both ends of that period
and the day after it. -/
example : lateness englandWales 5 (oct2023 20) (oct2023 27) = .withinSecondLimit := by decide
example : lateness englandWales 5 (oct2023 25) (oct2023 27) = .withinSecondLimit := by decide
example : lateness englandWales 5 (oct2023 26) (oct2023 27) = .withinOneDay := by decide
example : lateness englandWales 5 (oct2023 19) (oct2023 27) = .earlier := by decide

/-- PD 45 Table 14 example (3): trial Thursday 26 October; removal "on or
after Thursday 19 October, but before Wednesday 25 October". -/
example : lateness englandWales 5 (oct2023 19) (oct2023 26) = .withinSecondLimit := by decide
example : lateness englandWales 5 (oct2023 24) (oct2023 26) = .withinSecondLimit := by decide
example : lateness englandWales 5 (oct2023 25) (oct2023 26) = .withinOneDay := by decide
example : lateness englandWales 5 (oct2023 18) (oct2023 26) = .earlier := by decide

end PD45Examples

/-! ### r 45.45(1)(a): "damages" in a claim with no monetary value -/

/-- r 45.45(1)(a)(ii)–(iii): the damages used for Table 12, given the money
relief (pence, `none` if no money claim) and whether there is also a
non-money claim.

Modelling choice: r 45.45(1)(a)(ii) gives deemed sums only for bands 2–4
(£10,000, £15,000, £20,000). For a band 1 claim with no monetary value the
rule is silent; the model returns `none` (no figure fixed by the rule)
[QA r45-45-1-a-ii-band1]. -/
def ftDeemedDamages (b : Band) (money : Option Nat) (nonMoney : Bool) : Option Nat :=
  let deemed : Option Nat :=
    match b with
    | .one => none
    | .two => some (pounds 10000)
    | .three => some (pounds 15000)
    | .four => some (pounds 20000)
  match money, nonMoney with
  | some m, false => some m
  | some m, true => deemed.map (· + m)
  | none, true => deemed
  | none, false => some 0

/-! ### Boundary examples for Table 12 (in pence) -/

/-- Band 2, stage A at £1,000: the greater of £681 and £124 + £200 is £681. -/
example : table12 .A .two (pounds 1000) 0 = pounds 681 := by decide
/-- Band 2, stage A: £124 + 20% overtakes £681 at £2,785. -/
example : table12 .A .two (pounds 2785) 0 = pounds 681 := by decide
example : table12 .A .two (pounds 2790) 0 = pounds 682 := by decide
/-- Band 2, stage A at exactly £5,000: £124 + £1,000 = £1,124 ... -/
example : table12 .A .two (pounds 5000) 0 = pounds 1124 := by decide
/-- ... and at £5,000.01 the second row applies: £1,342 (+ 15% of 1p, which
rounds to nothing). -/
example : table12 .A .two (pounds 5000 + 1) 0 = pounds 1342 := by decide
/-- Band 2, stage A at exactly £10,000: £1,342 + £750 = £2,092; at
£10,000.01: £2,374. -/
example : table12 .A .two (pounds 10000) 0 = pounds 2092 := by decide
example : table12 .A .two (pounds 10000 + 1) 0 = pounds 2374 := by decide
/-- Band 3, stage A at £5,000: £1,136 + 17.5% = £2,011; at £5,000.01: £2,271. -/
example : table12 .A .three (pounds 5000) 0 = pounds 2011 := by decide
example : table12 .A .three (pounds 5000 + 1) 0 = pounds 2271 := by decide
/-- Band 3, stage A at £10,000: £2,271 + 12.5% of £5,000 = £2,896; above: £3,097. -/
example : table12 .A .three (pounds 10000) 0 = pounds 2896 := by decide
example : table12 .A .three (pounds 10000 + 1) 0 = pounds 3097 := by decide
/-- Band 1, stage A: nil up to £10,000, then £599. -/
example : table12 .A .one (pounds 10000) 0 = 0 := by decide
example : table12 .A .one (pounds 10000 + 1) 0 = pounds 599 := by decide
/-- Band 4, stage A, £20,000 damages, 2 extra defendants:
£2,684 + £3,000 + 2 × £526 = £6,736. -/
example : table12 .A .four (pounds 20000) 2 = pounds 6736 := by decide
/-- Band 3 at trial, £18,000: £5,265 + 30% = £10,665. -/
example : table12 .C .three (pounds 18000) 0 = pounds 10665 := by decide
/-- Band 4 at trial, £25,000, one extra defendant: £8,155 + £10,000 + £785 = £18,940. -/
example : table12 .C .four (pounds 25000) 1 = pounds 18940 := by decide
/-- Trial advocacy fee boundaries: £3,000 gives £619, £3,000.01 gives £877,
£10,000 gives £877, £10,000.01 gives £1,342, £15,000 gives £1,342, and any
higher value gives £2,168. -/
example : table12D .two (pounds 3000) = pounds 619 := by decide
example : table12D .two (pounds 3000 + 1) = pounds 877 := by decide
example : table12D .two (pounds 10000) = pounds 877 := by decide
example : table12D .two (pounds 10000 + 1) = pounds 1342 := by decide
example : table12D .two (pounds 15000) = pounds 1342 := by decide
example : table12D .two (pounds 15000 + 1) = pounds 2168 := by decide
example : table12D .four (pounds 15000 + 1) = pounds 2994 := by decide
/-- D(6): 75% of the £2,168 fee is £1,626. -/
example : table12LateFee Calendar.englandWales .one (pounds 20000)
    (Date.ofYMD 2023 10 19) (Date.ofYMD 2023 10 23) = pounds 1626 := by decide

/-! ### Theorems about Table 12 -/

/-- Adjacent stages of Table 12 (A ≤ B(1) ≤ B(2) ≤ B(3) ≤ C) in every band. -/
theorem table12_step (b : Band) (d e : Nat) :
    table12 .A b d e ≤ table12 .B1 b d e ∧ table12 .B1 b d e ≤ table12 .B2 b d e ∧
    table12 .B2 b d e ≤ table12 .B3 b d e ∧ table12 .B3 b d e ≤ table12 .C b d e := by
  cases b <;> simp only [table12, table12A, table12Issued] <;> (repeat' split) <;>
    simp only [pounds, pctOf, permilleOf] at * <;> omega

/-- Table 12 is monotone in the **stage**: within any band, settling later
never yields lower fixed costs (A ≤ B(1) ≤ B(2) ≤ B(3) ≤ C), for any damages
and number of defendants. -/
theorem table12_mono_stage (b : Band) (s s' : FTStage) (d e : Nat)
    (h : s.toNat ≤ s'.toNat) : table12 s b d e ≤ table12 s' b d e := by
  have := table12_step b d e
  cases s <;> cases s' <;> simp only [FTStage.toNat] at h <;> omega

/-- Table 12 is monotone in the **damages** at every stage and band:
recovering more never reduces the fixed costs (including across the
£5,000 and £10,000 boundaries of stage A, where the table jumps upwards). -/
theorem table12_mono_damages (s : FTStage) (b : Band) (d d' e : Nat)
    (h : d ≤ d') : table12 s b d e ≤ table12 s b d' e := by
  cases s <;> cases b <;>
    simp only [table12, table12A, table12Issued] <;> (repeat' split) <;>
    simp only [pounds, pctOf, permilleOf] at * <;> omega

/-- Table 12 is monotone in the number of extra defendants. -/
theorem table12_mono_defendants (s : FTStage) (b : Band) (d e e' : Nat)
    (h : e ≤ e') : table12 s b d e ≤ table12 s b d e' := by
  cases s <;> cases b <;>
    simp only [table12, table12A, table12Issued] <;> (repeat' split) <;>
    simp only [pounds, pctOf, permilleOf] at * <;> omega

/-- At **stage A** (pre-issue settlement) Table 12 is monotone in the
**band** for every value of damages. -/
theorem table12A_mono_band (b b' : Band) (d e : Nat) (h : b.toNat ≤ b'.toNat) :
    table12 .A b d e ≤ table12 .A b' d e := by
  cases b <;> cases b' <;> simp only [Band.toNat] at h <;>
    simp only [table12, table12A] <;> (repeat' split) <;>
    simp only [pounds, pctOf, permilleOf] at * <;> omega

/-- Table 12 is **not** monotone in band after issue: with damages of £1,000 a band 1
claim settled at B(1) recovers £2,168 but a band 2 claim only £1,645.
[QA pd45-table12] -/
theorem table12_band1_exceeds_band2 :
    table12 .B1 .two (pounds 1000) 0 < table12 .B1 .one (pounds 1000) 0 := by decide

/-- Table 12 is **not** monotone in band after issue: with damages of £1,000 and one
defendant, band 3 at B(1) gives £3,503 but band 4 only £3,497.
[QA pd45-table12] The crossover is £1,030. -/
theorem table12_band3_exceeds_band4 :
    table12 .B1 .four (pounds 1000) 0 < table12 .B1 .three (pounds 1000) 0 := by decide

/-- From damages of **£3,615** Table 12 is monotone in band at every stage.
"Damages" are the agreed damages or the amount awarded (r 45.45(1)(a)(iv)),
so a fast track claim can fall below that figure.
[QA pd45-table12] -/
theorem table12_mono_band (s : FTStage) (b b' : Band) (d e : Nat)
    (hd : pounds 3615 ≤ d) (h : b.toNat ≤ b'.toNat) :
    table12 s b d e ≤ table12 s b' d e := by
  cases s
  · exact table12A_mono_band b b' d e h
  all_goals
    cases b <;> cases b' <;> simp only [Band.toNat] at h <;>
    simp only [table12, table12Issued, pounds, pctOf] at * <;> omega

/-- The £3,615 bound is sharp: at £3,614 band 1 still recovers more than
band 2 at B(1).
[QA pd45-table12] -/
theorem table12_band_threshold_sharp :
    table12 .B1 .two (pounds 3614) 0 < table12 .B1 .one (pounds 3614) 0 := by decide

/-- [QA pd45-table12] The band 1 / band 2 crossovers at the other issued
stages: band 2 equals band 1 at £1,035 at B(2) and at £3,100 at B(3) and C,
and is below band 1 when the damages are £1 lower. -/
theorem table12_band_crossovers :
    table12 .B2 .two (pounds 1035) 0 = table12 .B2 .one (pounds 1035) 0 ∧
      table12 .B2 .two (pounds 1034) 0 < table12 .B2 .one (pounds 1034) 0 ∧
      table12 .B3 .two (pounds 3100) 0 = table12 .B3 .one (pounds 3100) 0 ∧
      table12 .B3 .two (pounds 3099) 0 < table12 .B3 .one (pounds 3099) 0 ∧
      table12 .C .two (pounds 3100) 0 = table12 .C .one (pounds 3100) 0 ∧
      table12 .C .two (pounds 3099) 0 < table12 .C .one (pounds 3099) 0 ∧
      table12 .B1 .four (pounds 1030) 0 = table12 .B1 .three (pounds 1030) 0 ∧
      table12 .B1 .four (pounds 1029) 0 < table12 .B1 .three (pounds 1029) 0 := by decide

/-- Table 12 trial advocacy fees are monotone in the value of the claim. -/
theorem table12D_mono_value (b : Band) (v v' : Nat) (h : v ≤ v') :
    table12D b v ≤ table12D b v' := by
  cases b <;> simp only [table12D] <;> (repeat' split) <;> simp only [pounds] at * <;> omega

/-- Band 4 trial advocacy fees are at least those of every other band. -/
theorem table12D_band4_max (b : Band) (v : Nat) : table12D b v ≤ table12D .four v := by
  cases b <;> simp only [table12D] <;> (repeat' split) <;> simp only [pounds] at * <;> omega

/-- D(6) (75%) never exceeds D(5) (100%). -/
theorem lateFee_le_fee (cal : Calendar) (b : Band) (v : Nat) (s t : Date) :
    table12LateFee cal b v s t ≤ table12D b v := by
  unfold table12LateFee pctOf
  cases lateness cal 2 s t <;> simp only [Lateness.percent] <;> omega

/-! ## r 45.46 and Table 13: specialist legal advice (band 4) -/

/-- The items in Table 13. -/
inductive Table13Item
  /-- A. Providing post-issue advice in writing or in conference: £1,000. -/
  | advice
  /-- B. Drafting a statement of case: £500. -/
  | drafting
  deriving DecidableEq, Repr

/-- **Table 13**, in pence. -/
def table13 : Table13Item → Nat
  | .advice => pounds 1000
  | .drafting => pounds 500

/-- The facts for r 45.46(1)–(2). -/
structure SpecialistAdvice where
  /-- r 45.46(1): the claim would normally be assigned to band 4. -/
  band4 : Bool
  /-- r 45.46(2)(a)(i): from a specialist legal representative on a matter
  within their specialist expertise. -/
  specialistWithinExpertise : Bool
  /-- r 45.46(2)(a)(ii): from the intended trial advocate. -/
  intendedTrialAdvocate : Bool
  /-- r 45.46(2)(b): the use of that person is justified. -/
  justified : Bool
  deriving DecidableEq, Repr

/-- r 45.46(1)–(2): when the Table 13 costs may be allowed. -/
abbrev table13Allowable (a : SpecialistAdvice) : Prop :=
  a.band4 = true ∧ (a.specialistWithinExpertise = true ∨ a.intendedTrialAdvocate = true)
    ∧ a.justified = true

/-- r 45.46(3): the number of advices the court may order to be paid for:
one, unless further advice is justified (then the court decides how many;
`none` means no limit imposed by the rule). -/
def maxAdvices (furtherJustified : Bool) : Option Nat :=
  if furtherJustified then none else some 1

/-! ## r 45.47: advice in claims started under the RTA or EL/PL Protocol -/

/-- r 45.47(2): the additional amount, £150, in pence. -/
def protocolAdviceExtra : Nat := pounds 150

/-- The facts for r 45.47. -/
structure ProtocolAdvice where
  /-- r 45.47(1): the claim started under the RTA or EL/PL Protocol. -/
  startedUnderProtocol : Bool
  /-- r 45.47(2)(a): advice from a legal representative as the Protocol provides. -/
  protocolAdvice : Bool
  /-- r 45.47(2)(b): specialist advice on damages where the claimant is a
  child, within their particular expertise and reasonably required. -/
  childSpecialistAdvice : Bool
  deriving DecidableEq, Repr

/-- r 45.47(2): the extra amount allowable (pence). -/
def protocolAdviceAllowance (a : ProtocolAdvice) : Nat :=
  if a.startedUnderProtocol && (a.protocolAdvice || a.childSpecialistAdvice)
  then protocolAdviceExtra else 0

/-! ## r 45.48: preliminary issue or separate trial (fast track) -/

/-- r 45.48(1): costs of a party who wins a preliminary issue concluded in
stage `s`. -/
def ftPreliminaryIssueCosts (s : FTStage) (b : Band) (d e : Nat) : Nat := table12 s b d e

/-- r 45.48(2): the further (or, for the other party, the only) fixed costs
on conclusion of the claim in stage `s`: the stage amount less the stage
B(1) amount. -/
def ftCostsAfterPreliminaryIssue (s : FTStage) (b : Band) (d e : Nat) : Nat :=
  table12 s b d e - table12 .B1 b d e

/-- r 45.48(1)–(2): a party who wins a preliminary issue concluded in stage
B(1) and then wins the claim at stage `s` (at or after B(1)) recovers in
total exactly the Table 12 figure for stage `s`: the B(1) deduction prevents
double recovery. -/
theorem ft_preliminary_issue_no_double_recovery (s : FTStage) (b : Band) (d e : Nat)
    (h : 1 ≤ s.toNat) :
    ftPreliminaryIssueCosts .B1 b d e + ftCostsAfterPreliminaryIssue s b d e
      = table12 s b d e := by
  have := table12_mono_stage b .B1 s d e h
  unfold ftPreliminaryIssueCosts ftCostsAfterPreliminaryIssue
  omega

/-- r 45.48(3): costs of a preliminary issue are payable within 14 days of
the order unless the court orders otherwise. -/
abbrev ftPreliminaryIssuePaidInTime (cal : Calendar) (order paid : Date) : Prop :=
  withinDaysAfter cal 14 order paid

/-! ## Table 14 (r 45.50): the intermediate track -/

/-- The cumulative stages of Table 14 (r 45.50(2)(c)): S1, S3, S4, S5, S6 and
S8. Stages S2, S7 and S9–S15 are separate sums (r 45.50(2)(d)). -/
inductive ITStage
  /-- S1: from pre-issue up to and including the date of service of the defence. -/
  | S1
  /-- S3: from service of the defence up to the earlier of the date set for
  the CMC or the order giving directions under r 28.2. -/
  | S3
  /-- S4: from the end of S3 up to and including the date set for inspection. -/
  | S4
  /-- S5: from the end of S4 up to and including the later of the dates set
  for witness statements or expert reports. -/
  | S5
  /-- S6: from the end of S5 up to and including the date set for the PTR or
  up to 14 days before trial, whichever is earlier. -/
  | S6
  /-- S8: from the end of S6 up to the date of the trial. -/
  | S8
  deriving DecidableEq, Repr

/-- The order of the Table 14 cumulative stages (their printed numbers). -/
def ITStage.toNat : ITStage → Nat
  | .S1 => 1
  | .S3 => 3
  | .S4 => 4
  | .S5 => 5
  | .S6 => 6
  | .S8 => 8

/-- **Table 14, cumulative stages**, in pence, for band `b`, damages `d`
(pence). `bundle` says whether the party prepared the trial bundle (S8 is
reduced if it did not).

| | Band 1 | Band 2 | Band 3 | Band 4 |
|---|---|---|---|---|
| S1 | £1,652 + 3% | £5,162 + 6% | £6,607 + 6% | £9,601 + 8% |
| S3 | £4,129 + 10% | £7,949 + 12% | £9,394 + 12% | £13,420 + 14% |
| S4 | £4,749 + 12% | £9,704 + 14% | £11,356 + 14% | £16,517 + 16% |
| S5 | £5,368 + 12% | £11,356 + 16% | £12,388 + 16% | £20,647 + 18% |
| S6 | £6,091 + 15% | £15,485 + 16% | £16,517 + 16% | £24,776 + 18% |
| S8 | £6,813 + 15%, less £599 | £17,550 + 20%, less £898 | £19,614 + 20%, less £1,239 | £29,938 + 22%, less £1,445 |

(percentages of the damages; the S8 deduction applies "if that party did not
prepare the trial bundle"). -/
def bundleDeduction (bundle : Bool) (x : Nat) : Nat :=
  match bundle with
  | true => 0
  | false => x

/-- (See the table above.) -/
def table14 (s : ITStage) (b : Band) (d : Nat) (bundle : Bool) : Nat :=
  match s, b with
  | .S1, .one => pounds 1652 + pctOf 3 d
  | .S1, .two => pounds 5162 + pctOf 6 d
  | .S1, .three => pounds 6607 + pctOf 6 d
  | .S1, .four => pounds 9601 + pctOf 8 d
  | .S3, .one => pounds 4129 + pctOf 10 d
  | .S3, .two => pounds 7949 + pctOf 12 d
  | .S3, .three => pounds 9394 + pctOf 12 d
  | .S3, .four => pounds 13420 + pctOf 14 d
  | .S4, .one => pounds 4749 + pctOf 12 d
  | .S4, .two => pounds 9704 + pctOf 14 d
  | .S4, .three => pounds 11356 + pctOf 14 d
  | .S4, .four => pounds 16517 + pctOf 16 d
  | .S5, .one => pounds 5368 + pctOf 12 d
  | .S5, .two => pounds 11356 + pctOf 16 d
  | .S5, .three => pounds 12388 + pctOf 16 d
  | .S5, .four => pounds 20647 + pctOf 18 d
  | .S6, .one => pounds 6091 + pctOf 15 d
  | .S6, .two => pounds 15485 + pctOf 16 d
  | .S6, .three => pounds 16517 + pctOf 16 d
  | .S6, .four => pounds 24776 + pctOf 18 d
  | .S8, .one => pounds 6813 + pctOf 15 d - bundleDeduction bundle (pounds 599)
  | .S8, .two => pounds 17550 + pctOf 20 d - bundleDeduction bundle (pounds 898)
  | .S8, .three => pounds 19614 + pctOf 20 d - bundleDeduction bundle (pounds 1239)
  | .S8, .four => pounds 29938 + pctOf 22 d - bundleDeduction bundle (pounds 1445)

/-- **Table 14 S2**: specialist legal representative providing post-issue
advice or drafting a statement of case: £2,065 (bands 1, 2); bands 3 and 4
(a) £2,374 or (b) £3,613 "if counsel is also instructed to draft a defence
to a counterclaim". -/
def table14S2 (b : Band) (defenceToCounterclaim : Bool) : Nat :=
  match b with
  | .one | .two => pounds 2065
  | .three | .four => if defenceToCounterclaim then pounds 3613 else pounds 2374

/-- **Table 14 S7**: specialist advising after the defence: £1,445 / £1,755 /
£2,374 / £2,994. -/
def table14S7 : Band → Nat
  | .one => pounds 1445
  | .two => pounds 1755
  | .three => pounds 2374
  | .four => pounds 2994

/-- **Table 14 S9**: attendance of a legal representative (other than the
trial advocate) at trial, per day: £599 / £898 / £1,239 / £1,445. -/
def table14S9 : Band → Nat
  | .one => pounds 599
  | .two => pounds 898
  | .three => pounds 1239
  | .four => pounds 1445

/-- **Table 14 S10**: advocacy fee, day 1: £3,303 / £3,613 / £4,129 / £5,988. -/
def table14S10 : Band → Nat
  | .one => pounds 3303
  | .two => pounds 3613
  | .three => pounds 4129
  | .four => pounds 5988

/-- **Table 14 S11**: advocacy fees for subsequent days: £1,445 / £1,755 /
£2,065 / £2,994. -/
def table14S11 : Band → Nat
  | .one => pounds 1445
  | .two => pounds 1755
  | .three => pounds 2065
  | .four => pounds 2994

/-- **Table 14 S12**: handing down of a reserved judgment and consequential
matters, where dealt with separately: £599 in every band. -/
def table14S12 (_ : Band) : Nat := pounds 599

/-- **Table 14 S13**: ADR, payable once only where a mediation or joint
settlement meeting takes place: £1,239 in every band. -/
def table14S13 (_ : Band) : Nat := pounds 1239

/-- **Table 14 S14**: specialist attendance at the S13 mediation or JSM,
once only: £1,445 / £1,755 / £2,065 / £2,374. -/
def table14S14 : Band → Nat
  | .one => pounds 1445
  | .two => pounds 1755
  | .three => pounds 2065
  | .four => pounds 2374

/-- **Table 14 S15**: approval of a settlement for a child, unless approved at
trial: £1,239 / £1,445 / £1,755 / £2,065. -/
def table14S15 : Band → Nat
  | .one => pounds 1239
  | .two => pounds 1445
  | .three => pounds 1755
  | .four => pounds 2065

/-- **Table 14 S16**: advocacy fee where a listed claim is removed from the
list or settled on the day of trial or not more than 1 day before (100% of
S10) or more than 1 but not more than 5 days before (75% of S10). -/
def table14S16 (cal : Calendar) (b : Band) (s trial : Date) : Nat :=
  pctOf (lateness cal 5 s trial).percent (table14S10 b)

/-- A trial, as the list of its days; each entry says whether on that day
the trial lasted no more than half a day. -/
abbrev TrialDays := List Bool

/-- A per-day fee less 50% for a day on which the trial lasts no more than
half a day (S9, S11). -/
def perDay (fee : Nat) (halfDay : Bool) : Nat :=
  if halfDay then fee - pctOf 50 fee else fee

/-- **Table 14 S9–S11** for a whole trial: S9 for every day (halved for
half days); S10 for day 1; S11 for each subsequent day (halved for half
days).

Modelling choice: S10 (day 1) has no half-day reduction, as printed; S9
applies to day 1 as well as later days, since it is "per day". -/
def table14TrialFees (b : Band) : TrialDays → Nat
  | [] => 0
  | h :: rest =>
    perDay (table14S9 b) h + table14S10 b
      + (rest.map (fun x => perDay (table14S9 b) x + perDay (table14S11 b) x)).sum

/-- r 45.50(3): S1 costs are assessed up to the S1 figure as a maximum,
except in a personal injury claim, where the S1 figure is fixed.
`assessed` is the assessed figure (pence). -/
def itS1Allowed (b : Band) (d : Nat) (personalInjury : Bool) (assessed : Nat) : Nat :=
  if personalInjury then table14 .S1 b d true else min assessed (table14 .S1 b d true)

/-- r 45.50(3): S1 never exceeds the table figure. -/
theorem itS1Allowed_le (b : Band) (d : Nat) (pi : Bool) (a : Nat) :
    itS1Allowed b d pi a ≤ table14 .S1 b d true := by
  cases pi <;> simp only [itS1Allowed, Bool.false_eq_true, ↓reduceIte] <;> omega

/-- r 45.50(4): the S2, S7 and S14 costs are allowed only where the advice /
drafting / attendance is by a specialist legal representative within their
expertise or by the intended trial advocate, and the use of that person is
justified.

[QA r45-50-4] The rule prints "(a) legal advice is obtained from, or a
statement of case is drafted by— (b) a specialist legal representative in
respect of a matter within their specialist expertise; or (c) the intended
trial advocate; and (d) the use of that person to provide the advice or
draft the statement of case is justified." (b) and (c) are sub-limbs of
(a). Modelling choice: the model reads them as (a)(i), (a)(ii) and (b), the structure of
r 45.46(2) (`table13Allowable`). -/
abbrev itSpecialistStageAllowed (specialistWithinExpertise intendedTrialAdvocate justified : Bool) :
    Prop :=
  (specialistWithinExpertise = true ∨ intendedTrialAdvocate = true) ∧ justified = true

/-- [QA r45-50-4] One reading of the lettering as printed, with (b), (c)
and (d) as limbs of equal rank ("(b) ...; or (c) ...; and (d) ..."), in
which the closing "and (d)" attaches only to (c): a specialist then
qualifies without the use being justified. -/
abbrev itSpecialistStageAllowedFlat (specialistWithinExpertise intendedTrialAdvocate justified :
    Bool) : Prop :=
  specialistWithinExpertise = true ∨ (intendedTrialAdvocate = true ∧ justified = true)

/-- [QA r45-50-4] The two readings differ where a specialist's use is not
justified. -/
theorem itSpecialist_readings_differ :
    itSpecialistStageAllowedFlat true false false ∧ ¬ itSpecialistStageAllowed true false false := by
  decide

/-- r 45.50(2)(b)(ii)–(iii): the damages used for Table 14 where there is a
claim with no monetary value: £25,000 / £50,000 / £75,000 / £100,000 by
band, added to any money claim. -/
def itDeemedDamages (b : Band) (money : Option Nat) (nonMoney : Bool) : Nat :=
  let deemed : Nat :=
    match b with
    | .one => pounds 25000
    | .two => pounds 50000
    | .three => pounds 75000
    | .four => pounds 100000
  (money.getD 0) + (if nonMoney then deemed else 0)

/-! ### Examples for Table 14 -/

/-- Band 1, S1, £30,000 damages: £1,652 + £900 = £2,552. -/
example : table14 .S1 .one (pounds 30000) true = pounds 2552 := by decide
/-- Band 2, S6, £60,000: £15,485 + 16% = £25,085. -/
example : table14 .S6 .two (pounds 60000) true = pounds 25085 := by decide
/-- Band 4, S8, £100,000, no bundle prepared: £29,938 + £22,000 − £1,445 = £50,493. -/
example : table14 .S8 .four (pounds 100000) false = pounds 50493 := by decide
/-- A three-day band 3 trial with a half day on day 3:
S9 £1,239 + £1,239 + £619.50; S10 £4,129; S11 £2,065 + £1,032.50 = £10,324. -/
example : table14TrialFees .three [false, false, true] = pounds 10324 := by decide
/-- S16(b): 75% of the band 4 day-1 fee £5,988 is £4,491. -/
example : table14S16 Calendar.englandWales .four (Date.ofYMD 2023 10 20) (Date.ofYMD 2023 10 27)
    = pounds 4491 := by decide
/-- r 45.50(2)(b)(ii): a band 3 claim for £40,000 plus an injunction is
treated as £115,000 damages. -/
example : itDeemedDamages .three (some (pounds 40000)) true = pounds 115000 := by decide

/-! ### Theorems about Table 14 -/

/-- Table 14 is monotone in the **stage** for the cumulative stages
(S1 ≤ S3 ≤ S4 ≤ S5 ≤ S6 ≤ S8), even where the S8 bundle deduction applies. -/
theorem table14_mono_stage (b : Band) (s s' : ITStage) (d : Nat) (bundle : Bool)
    (h : s.toNat ≤ s'.toNat) : table14 s b d bundle ≤ table14 s' b d bundle := by
  cases s <;> cases s' <;> simp only [ITStage.toNat] at h <;> cases b <;> cases bundle <;>
    simp only [table14, bundleDeduction, pounds, pctOf] at * <;> omega

/-- Table 14 is monotone in the **band** at every cumulative stage, for all
damages. -/
theorem table14_mono_band (s : ITStage) (b b' : Band) (d : Nat) (bundle : Bool)
    (h : b.toNat ≤ b'.toNat) : table14 s b d bundle ≤ table14 s b' d bundle := by
  cases s <;> cases b <;> cases b' <;> simp only [Band.toNat] at h <;> cases bundle <;>
    simp only [table14, bundleDeduction, pounds, pctOf] at * <;> omega

/-- Table 14 is monotone in the **damages**. -/
theorem table14_mono_damages (s : ITStage) (b : Band) (d d' : Nat) (bundle : Bool)
    (h : d ≤ d') : table14 s b d bundle ≤ table14 s b d' bundle := by
  cases s <;> cases b <;> cases bundle <;>
    simp only [table14, bundleDeduction, pounds, pctOf] at * <;> omega

/-- Preparing the trial bundle never reduces the S8 costs. -/
theorem table14_bundle (s : ITStage) (b : Band) (d : Nat) :
    table14 s b d false ≤ table14 s b d true := by
  cases s <;> cases b <;>
    simp only [table14, bundleDeduction, pounds, pctOf] at * <;> omega

/-- The separate sums S2, S7, S9, S10, S11, S14 and S15 are monotone in band. -/
theorem table14_separate_mono_band (b b' : Band) (h : b.toNat ≤ b'.toNat) :
    table14S7 b ≤ table14S7 b' ∧ table14S9 b ≤ table14S9 b' ∧ table14S10 b ≤ table14S10 b'
      ∧ table14S11 b ≤ table14S11 b' ∧ table14S14 b ≤ table14S14 b'
      ∧ table14S15 b ≤ table14S15 b' ∧ table14S2 b false ≤ table14S2 b' false := by
  cases b <;> cases b' <;> simp only [Band.toNat] at h <;>
    simp only [table14S7, table14S9, table14S10, table14S11, table14S14, table14S15,
      table14S2, pounds, Bool.false_eq_true, ↓reduceIte] <;> omega

/-- r 45.50(3): in a non-PI claim the S1 costs are capped by, never fixed
at, the table figure: an assessment below the figure is what is allowed. -/
example : itS1Allowed .two (pounds 40000) false (pounds 3000) = pounds 3000 := by decide
example : itS1Allowed .two (pounds 40000) true (pounds 3000) = pounds 7562 := by decide

/-! ## r 45.51: preliminary issue or separate trial (intermediate track) -/

/-- r 45.51(2): the further (or only) fixed costs on conclusion of the
claim at cumulative stage `s`: the stage amount less the S3 amount (to
which trial fees and S9, S12–S14 are added as the rule says).

[QA r45-51-1-a-2-c] r 45.51(1)(a) and (2)(c) read "if there has been a
trial, those fees appropriate in stages S8 and 9", as in S.I. 2023/572
Sch 3 as made. Besides the missing "S", S9 is named again in (1)(b) and
(2)(d), and the trial advocacy fees S10 and S11 are named nowhere in
r 45.51(1)–(2), so "S8, S10 and S11" may have been intended. Modelling
choice: read as "S8 and S9" (`prelimTrialFeesAsPrinted`). -/
def itCostsAfterPreliminaryIssue (s : ITStage) (b : Band) (d : Nat) (bundle : Bool) : Nat :=
  table14 s b d bundle - table14 .S3 b d true

/-- [QA r45-51-1-a-2-c] The per-day trial fees added under r 45.51(1)(a) or
(2)(c) on the reading "stages S8 and S9": the S9 attendance fee for each
day (halved for half days). -/
def prelimTrialFeesAsPrinted (b : Band) (days : TrialDays) : Nat :=
  (days.map (fun h => perDay (table14S9 b) h)).sum

/-- [QA r45-51-1-a-2-c] The same on the reading "stages S8, S10 and S11":
the S10 advocacy fee for day 1 and S11 for each later day. -/
def prelimTrialFeesAdvocacy (b : Band) : TrialDays → Nat
  | [] => 0
  | _ :: rest => table14S10 b + (rest.map (fun h => perDay (table14S11 b) h)).sum

/-- [QA r45-51-1-a-2-c] For a one-day band 3 trial the reading "S8 and S9"
adds £1,239 (S9) and no advocacy fee; the reading "S8, S10 and S11" adds
the £4,129 day-1 advocacy fee. -/
theorem prelim_trial_fee_readings_differ :
    prelimTrialFeesAsPrinted .three [false] = pounds 1239 ∧
      prelimTrialFeesAdvocacy .three [false] = pounds 4129 := by decide

/-- r 45.51(1)–(2): a party who wins a preliminary issue concluded in S3 and
then wins on conclusion at a later cumulative stage recovers exactly the
Table 14 figure for that stage across the two orders. -/
theorem it_preliminary_issue_no_double_recovery (s : ITStage) (b : Band) (d : Nat)
    (h : 3 ≤ s.toNat) :
    table14 .S3 b d true + itCostsAfterPreliminaryIssue s b d true = table14 s b d true := by
  have := table14_mono_stage b .S3 s d true h
  unfold itCostsAfterPreliminaryIssue
  omega

/-- r 45.51(3): only one set of S13 and S14 fees may be recovered by any
party: the S13/S14 fees recoverable from `n` claimed sets. -/
def itAdrFeesRecoverable (b : Band) (setsClaimed : Nat) (specialist : Bool) : Nat :=
  if setsClaimed = 0 then 0
  else table14S13 b + (if specialist then table14S14 b else 0)

/-- r 45.51(5): preliminary-issue costs are payable within 14 days of the
order unless the court orders otherwise. -/
abbrev itPreliminaryIssuePaidInTime (cal : Calendar) (order paid : Date) : Prop :=
  withinDaysAfter cal 14 order paid

/-! ## Comparing the intermediate track with the fast track

The two tables are not stage-for-stage comparable (their stages are cut at
different procedural points), but three comparisons are meaningful:
settlement before the defence / before issue (Table 14 S1 vs Table 12 A),
disposal at trial (S8 vs C), and the advocacy fee (S10 vs D). -/

/-- **Trial**: for damages up to £100,000 (the top of the intermediate track)
and a single defendant, the intermediate track trial costs S8 in band `b`
are at least the fast track stage C costs in the same band, whether or not
the party prepared the bundle. [QA pd45-tables12-14] -/
theorem it_trial_ge_ft_trial (b : Band) (d : Nat) (bundle : Bool)
    (hd : d ≤ pounds 100000) : table12 .C b d 0 ≤ table14 .S8 b d bundle := by
  cases b <;> cases bundle <;>
    simp only [table12, table12Issued, table14, bundleDeduction, pounds, pctOf] at * <;> omega

/-- ... but with extra defendants this fails in band 4: at £100,000 with three extra
defendants the fast track C figure (£50,510) exceeds the intermediate S8
figure without the bundle (£50,493). [QA pd45-tables12-14] -/
theorem ft_trial_can_exceed_it_trial :
    table14 .S8 .four (pounds 100000) false < table12 .C .four (pounds 100000) 3 := by decide

/-- **Early settlement**: within the fast track's value range (damages up to
£25,000) and with at most 9 extra defendants, the intermediate S1 figure
is at least the fast track pre-issue figure A in the same band.
[QA pd45-tables12-14] -/
theorem it_S1_ge_ft_A (b : Band) (d e : Nat) (hd : d ≤ pounds 25000) (he : e ≤ 9) :
    table12 .A b d e ≤ table14 .S1 b d true := by
  cases b <;> simp only [table12, table12A, table14] <;> (repeat' split) <;>
    simp only [pounds, pctOf, permilleOf] at * <;> omega

/-- ... but at £100,000 in band 4 even with one defendant the fast track A
figure (£17,684) exceeds S1 (£17,601). From about £98,815 of damages the
Table 12 figure, at 15%, is higher than the Table 14 figure, at 8%.
[QA pd45-tables12-14] -/
theorem ft_A_can_exceed_it_S1 :
    table14 .S1 .four (pounds 100000) true < table12 .A .four (pounds 100000) 0 := by decide

/-- **Advocacy**: the intermediate track day-1 advocacy fee in any band is
more than the fast track trial advocacy fee in any band at any value. -/
theorem it_advocacy_gt_ft_advocacy (b b' : Band) (v : Nat) :
    table12D b v < table14S10 b' := by
  have h1 := table12D_band4_max b v
  have h2 : table12D .four v ≤ pounds 2994 := by
    simp only [table12D]; (repeat' split) <;> simp only [pounds] at * <;> omega
  cases b' <;> simp only [table14S10, pounds] at * <;> omega

/-! ## r 45.8 and Table 1: pre-action and interim applications -/

/-- The kind of application for Table 1. -/
inductive ApplicationKind
  /-- Table 1 row C: summary judgment (Part 24), an interim payment or an
  interim injunction (Part 25). -/
  | summaryJudgmentInterimPaymentOrInjunction
  /-- Any other pre-action or interim application (including, by r 45.14(3),
  an application to reallocate or to reconsider the complexity band). -/
  | other
  deriving DecidableEq, Repr

/-- Which table governs the claim, for Table 1. -/
inductive Table1Claim
  /-- A claim under Table 12 in complexity band `b`. -/
  | fastTrack (b : Band)
  /-- A claim to which Table 14 applies. -/
  | intermediate
  /-- A claim to which Table 15 (noise induced hearing loss) applies. -/
  | nihl
  deriving DecidableEq, Repr

/-- **Table 1** (r 45.8), in pence: A. bands 1–3 of Table 12: £250;
B. band 4 of Table 12 or a Table 14 or 15 claim: £333; C. summary judgment,
interim payment or interim injunction: £750. Any court fee is added.

Modelling choice: row C is read as overriding rows A and B (it is the
specific row for those applications). [QA pd45-table1-row-a] Row A reads "A
claim which would normally be or is assigned to complexity bands 1, 2 of 3
of Table 12" (PD 45, which is not on legislation.gov.uk); the model reads it
as "bands 1, 2 or 3". -/
def table1 (c : Table1Claim) (k : ApplicationKind) : Nat :=
  match k, c with
  | .summaryJudgmentInterimPaymentOrInjunction, _ => pounds 750
  | .other, .fastTrack .four => pounds 333
  | .other, .fastTrack _ => pounds 250
  | .other, .intermediate => pounds 333
  | .other, .nihl => pounds 333

/-- Table 1: an interim application never costs more than £750 or less than
£250. -/
theorem table1_bounds (c : Table1Claim) (k : ApplicationKind) :
    pounds 250 ≤ table1 c k ∧ table1 c k ≤ pounds 750 := by
  cases k <;> cases c <;> (try rename_i b; cases b) <;> decide

/-- Table 1: intermediate-track claims receive at least as much as any
fast-track claim for the same kind of application. -/
theorem table1_it_ge_ft (b : Band) (k : ApplicationKind) :
    table1 (.fastTrack b) k ≤ table1 .intermediate k := by
  cases k <;> cases b <;> decide

/-! ## r 45.6(2)–(3): the value of the claim for a defendant's costs -/

/-- How the claim form states the value of the claim. -/
inductive StatedValue
  /-- (a) an amount specified in the claim form (pence), before any deduction
  for contributory negligence, excluding any amount not in dispute,
  interest and costs (the caller passes the net figure). -/
  | specified (amount : Nat)
  /-- (b) no amount specified: the maximum the claimant reasonably expected
  to recover under the r 16.3 statement of value (pence). -/
  | statementOfValue (maximum : Nat)
  /-- (c) the claim form says the claimant cannot reasonably say how much
  is likely to be recovered. -/
  | cannotSay
  /-- No monetary value. -/
  | none
  deriving DecidableEq, Repr

/-- Which Section the claim is under for r 45.6(3). -/
inductive TrackSection
  | sectionVI
  | sectionVII
  deriving DecidableEq, Repr

/-- r 45.6(3): the "value of the claim" (pence) used as "damages" when
assessing or determining a defendant's Table 12 / Table 14 costs.

The words "or determining" were inserted in r 45.6(2) from 1 October 2024
by S.I. 2024/839 r 11(3) (so the rule also governs Section X fixed costs
determinations); it does not affect the computation. `nonMoney` says
whether the claim also (or only) includes a claim with no monetary value
(r 45.6(3)(d)–(e)); the no-value amounts are those of r 45.45(1)(a)(ii)
and r 45.50(2)(b)(ii).

Modelling choice: for a band 1 fast-track claim with no monetary value
r 45.45(1)(a)(ii) gives no figure, so the result is `none`. -/
def defendantClaimValue (t : TrackSection) (b : Band) (v : StatedValue) (nonMoney : Bool) :
    Option Nat :=
  let money : Option Nat :=
    match v, t with
    | .specified a, _ => some a
    | .statementOfValue m, _ => some m
    | .cannotSay, .sectionVI => some (pounds 25000)
    | .cannotSay, .sectionVII => some (pounds 100000)
    | .none, _ => none
  match t with
  | .sectionVI => ftDeemedDamages b money nonMoney
  | .sectionVII =>
    match money, nonMoney with
    | none, false => some 0
    | _, _ => some (itDeemedDamages b money nonMoney)

/-- r 45.6(3)(c): a fast track claim form that cannot say how much is likely
to be recovered is valued at £25,000 for the defendant's costs, so a
successful band 3 defendant at trial recovers £5,265 + 30% of £25,000 =
£12,765. -/
example : (defendantClaimValue .sectionVI .three .cannotSay false).map
    (fun v => table12 .C .three v 0) = some (pounds 12765) := by decide

/-- r 45.6(3)(c): the intermediate track default is £100,000. -/
example : defendantClaimValue .sectionVII .two .cannotSay false = some (pounds 100000) := by decide

/-- r 45.6(2)(b): if the claim is discontinued, the Table 12 / Table 14
stage is the stage at which it is discontinued (so the stage functions
above apply unchanged, with the date of discontinuance). -/
def defendantStageOnDiscontinuance (stageAtDiscontinuance : FTStage) : FTStage :=
  stageAtDiscontinuance

end Tracks
end Part45
end CPR
