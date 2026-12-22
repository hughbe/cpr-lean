import CPR.Part03.Main
import CPR.Part06.Service
import CPR.Part36.FixedCosts

/-!
# CPR Part 45: Fixed Costs

Sources:
* Rules: <https://www.legislation.gov.uk/uksi/1998/3132/part/45> (the definitive text, up to date to
  14 December 2026), compared with
  <https://www.justice.gov.uk/courts/procedure-rules/civil/rules/part45-fixed-costs>
  (page "Updated: Saturday, 6 April 2024"; the URL `.../rules/part45`
  returns 404). See "Source check" below.
* Tables: Practice Direction 45 – Tables of Fixed Costs (2024),
  <https://www.justice.gov.uk/courts/procedure-rules/civil/rules/part45-fixed-costs/practice-direction-45-fixed-costs>,
  page **"Updated: Thursday, 28 March 2024"**. Since 1 October 2023 every
  figure in Part 45 is in a PD 45 table (r 45.1(3), (7)(c)); the rules
  cannot be read without them, so the tables are formalised too. The
  figures are those printed on that page (the April 2024 uprated tables; no
  later uprating appears on the page).

This is the extended fixed recoverable costs regime of 1 October 2023. The
Part has ten Sections; there is **no** Intellectual Property Enterprise
Court scale-costs Section in this version of Part 45.

## Files (each type-checks on its own)

| File | Content |
|---|---|
| `CPR/Part45/Main.lean` | this table; Section I (rr 45.1–45.15A, except rr 45.6(2)–(3) and 45.8); Section X (rr 45.63–45.66); Tables 15A and 17 |
| `CPR/Part45/Commencement.lean` | Sections II–III (rr 45.16–45.26); Tables 2–9 |
| `CPR/Part45/Protocols.lean` | Sections IV–V (rr 45.27–45.42); Tables 10–11 |
| `CPR/Part45/Tracks.lean` | Sections VI–VII (rr 45.43–45.51); rr 45.6(2)–(3), 45.8; Tables 1, 12, 13, 14 |
| `CPR/Part45/NoiseInducedHearingLoss.lean` | Section VIII (rr 45.52–45.56); Table 15 |
| `CPR/Part45/Disbursements.lean` | Section IX (rr 45.57–45.62); Table 16 |

**Money is in pence** (`Nat`) in every file.

This file imports `CPR.Part36.FixedCosts` for r 45.15 (Part 36 offers in
Section VI, VII and VIII cases).

## Status of every rule

| Rule | Status |
|---|---|
| r 45.1 | formalised: (3) exact-fixed-costs rule and opt-out; (4)–(6), (10) exclusions; (8)–(9) which version of a table applies; (2), (7) structural |
| r 45.2 | structural: fixed costs are net of VAT |
| r 45.3 | formalised: London weighting (12.5%), with the PD 45 Section II hearing centres |
| r 45.4 | formalised: two-thirds caps, stage-by-stage computation, overall cap (with a modelling choice) |
| r 45.5 | formalised: one set + 25% per additional claimant; (8) apportionment of uplifts |
| r 45.6 | formalised: (1) here; (2)–(3) value of the claim in `Tracks.lean` |
| r 45.7 | formalised: (2) no costs for a counterclaim that is only a defence; (3) half of Type A + B = £250; (1) structural (list of rules applied) |
| r 45.8 | formalised in `Tracks.lean` (Table 1) |
| r 45.9 | formalised: exceptional circumstances gate |
| r 45.10 | formalised: vulnerability gate with the 20% test |
| r 45.11 | formalised: lesser of FRC and assessed costs below 120% |
| r 45.12 | formalised: (1) FRC only; (2) costs of the assessment, structural options |
| r 45.13 | formalised: ±50% of FRC, base excludes VAT, Part 36 additions, disbursements |
| r 45.14 | formalised: reallocation / band reassignment applies the new table from the outset; (3) Table 1 |
| r 45.15 | formalised: Part 36 displaces the Section; the r 36.23 / r 36.24 outcomes come from `CPR.Part36` (`FixedCosts.lean`) |
| r 45.15A | formalised: Table 15A, £1,280 plus listed disbursements; (3) VAT on those disbursements |
| r 45.16 | formalised in `Commencement.lean` |
| r 45.17–45.23 | formalised in `Commencement.lean` (Tables 2–7) |
| r 45.24–45.26 | formalised in `Commencement.lean` (Tables 8–9) |
| r 45.27–45.29 | formalised in `Protocols.lean` (Tables 10–11) |
| r 45.30–45.38, 45.40 | formalised in `Protocols.lean` (orders as sums of Table 10/11 items) |
| r 45.39 | structural (in `Protocols.lean`): Stage 1 and 2 costs paid are taken into account |
| r 45.41–45.42 | formalised in `Protocols.lean` |
| r 45.43–45.47, 45.49–45.50 | formalised in `Tracks.lean` (Tables 12–14) |
| r 45.48, 45.51 | partial, in `Tracks.lean`: preliminary issues formalised; r 45.48(4), r 45.51(6) (payments on account where costs cannot yet be quantified) not modelled |
| r 45.52–45.55 | formalised in `NoiseInducedHearingLoss.lean` (Table 15) |
| r 45.56 | omitted (revoked): omitted on 6 April 2024 by S.I. 2024/106 r 9(7) |
| r 45.57–45.61 | formalised in `Disbursements.lean` (which disbursements may be allowed; Table 16) |
| r 45.62 | formalised in `Disbursements.lean` (medical report fees) |
| r 45.63 | formalised: Precedent U 24 hours before the hearing; (3) structural |
| r 45.64 | formalised: time limits (21, 21, 14 days), Table 17 (£500), the 20% costs rule in (8) |
| r 45.65 | structural |
| r 45.66 | formalised: Part 36 does not apply |

Tally over the 67 rule numbers (45.1–45.66 and 45.15A): **61 formalised**,
**2 partial** (rr 45.48 and 45.51: the paragraphs on sums on account,
r 45.48(4) / r 45.51(6), are not modelled), **3 structural** (rr 45.2,
45.39, 45.65), **1 omitted** (r 45.56, omitted by S.I. 2024/106).

## Points in the official text

Unless stated otherwise, each of these is in S.I. 2023/572 Sch 3 as made
and is printed the same on legislation.gov.uk and justice.gov.uk
(14 December 2026).

* [QA r45-37-a] r 45.37(a) numbers both limbs "(i)" (`Protocols.lean`,
  `r45_37`).
* [QA r45-50-4] r 45.50(4) letters its limbs (a)–(d) where (b)–(c) are
  sub-limbs of (a) (`Tracks.lean`, `itSpecialistStageAllowed`).
* [QA r45-51-1-a-2-c] r 45.51(1)(a), (2)(c) say "stages S8 and 9"; the model reads
  this as S8 and S9. S9 is already named in (1)(b) and (2)(d), and the trial
  advocacy fees S10 and S11 are named nowhere in r 45.51(1)–(2), so S8,
  S10 and S11 may have been intended (`Tracks.lean`,
  `itCostsAfterPreliminaryIssue`).
* [QA pd45-table1-row-a] PD 45 Table 1 row A says "complexity bands 1, 2 of
  3"; the model reads this as "1, 2 or 3" (PD 45 is on justice.gov.uk only; `Tracks.lean`,
  `table1`).
* [QA r45-15-b] r 45.15(b) ends "rule 36.24 apples instead of the relevant
  Section"; the model reads it as "applies" (`governingRule`).
* [QA r45-54-1] r 45.54(1) begins "(1) ) In Table 15", with a stray
  parenthesis (`NoiseInducedHearingLoss.lean`).
* [QA r45-59-r45-1-7-b-ii] r 45.1(7)(b)(ii) names "the Pre-action Protocol
  for Low Value Personal Injury Claims (Employers’ Liability and Public
  Liability) Claims", with "Claims" twice (`Protocols.lean`,
  `Protocol.elpl`); r 45.59 (words substituted by S.I. 2024/839 r 11(9))
  reads "a disbursement of a type in mentioned in paragraphs (a) and (b)",
  with a surplus "in" (`Disbursements.lean`).
* [QA r27-15-1-r45-14] r 45.14(1) and (2) read "as if the claim been
  allocated" and "as if the claim been assigned", without "had"
  (`costsOnReallocation`).
* [QA r45-24-3-a] r 45.24(3)(a) defines "His Majesty’s Revenue and Customs
  charges"; rr 45.24(2), (4) and 45.26 use "HMRC charges"
  (`Commencement.lean`, `sectionIIIApplies`).
* [QA r45-52-2] r 45.52(2) is "Subject to rule 45.6(3)", a definition made
  for r 45.6(2)(a), which concerns Tables 12 and 14 and not Table 15
  (`NoiseInducedHearingLoss.lean`, `sectionVIIIApplies`).
* [QA r45-62-3] r 45.62(3) refers to "a report to which paragraph (1)
  applies"; the reports are listed in paragraph (2) (`Disbursements.lean`,
  `r45_62_3_readings_differ`).
* [QA r45-62-5] r 45.62(5) lists seven defined terms against six
  sub-paragraphs of paragraph 1.1 of the RTA Protocol, with a comma missing
  from the first list and "and" twice in the second (`Disbursements.lean`,
  `MedicalItem`).
* [QA part45-contents] The contents table does not match seven rule
  headings: r 45.6 "Defendants’ costs - assessment" (heading "Defendants’
  costs"); r 45.24 "Scope, interpretation and application" (heading
  "Scope, application and interpretation"); r 45.34 "Additional advice on
  value of claim" (heading "... on the value of the claim"); r 45.37 "...
  the defendant’s RTA Protocol offer" (heading "... relevant Protocol
  offer"); r 45.39 "Account of payment of Stage 1 fixed costs" (heading
  "... Stage 1 and Stage 2 fixed costs"); r 45.41 "Failure to comply with,
  or electing not to continue under, ..." (heading "... or continue under,
  ..."); r 45.64 "Determination where all parties agree ..." (heading
  "Determination where parties agree ..."). These have no effect on the
  model.

## Source check

The legislation.gov.uk text
<https://www.legislation.gov.uk/uksi/1998/3132/part/45> is "up to date with
all changes known to be in force on or before 14 December 2026".
Its "outstanding changes" box lists only S.I. 2026/97 r 7(3)(c), (4) (new
rr 77.1A(c), 77.2A), which do not touch Part 45. The current justice.gov.uk
Part 45 page (footer still "Updated: Saturday, 6 April 2024", but its text
already includes the October 2024 and April 2025 amendments) differs from
legislation.gov.uk only as follows; the model follows the
legislation.gov.uk text:

* [QA r45-7-1] r 45.7(1): S.I. 2023/572 Sch 3 as made read "49.50" for
  "45.50"; S.I. 2026/97 r 5(1) substituted "45.50" from 6 April 2026.
  justice.gov.uk still prints "45.46, 45.49 and 49.50 shall apply as if the
  counterclaim were a claim". `counterclaimRules` reads it as r 45.50.
* [QA r45-58-e-ii-bb] r 45.58(e)(ii)(bb): "the Motor Insurance Database"
  substituted by "Navigate (Motor Insurance Policy Database)" (6 April 2026,
  S.I. 2026/97 r 5(2)); justice.gov.uk omits this amendment (see
  `Disbursements.lean`).
* [QA r45-2] r 45.2: justice.gov.uk reads "VAT may be recovered in addition
  to the amount of fixed in costs rules 45.8 and 45.15A and in Section IV,
  ...", where legislation.gov.uk has "the amount of fixed costs in rules
  45.8 and 45.15A and Section IV, ...". This has no effect on the model.
* [QA b3-part45] The remaining differences are cosmetic: in r 45.5(8) justice.gov.uk has "entitled either
  to ... or to both" where legislation.gov.uk has "entitled to either ...,
  or to both"; the Section X heading punctuation; r 45.16(2)(a)(iii) shown
  as "(iii) Omitted" rather than dots; page footers older than the content.

Amendments of 2023–2025 shown on legislation.gov.uk and modelled in the
files: S.I. 2023/788 r 23 (rr 45.12(2)(b)(i), 45.16(2)(a)(ii)–(iii),
45.35(4), 45.57(2)(a)); S.I. 2024/106 r 9 (rr 45.1(3), (8)–(10), 45.5(6), (8),
45.15A, 45.30, 45.37, 45.56 omitted, 45.59, 45.60, 45.61(1)–(2)); S.I. 2024/839
r 11 (rr 45.2, 45.6(2) "or determining", 45.15A(3), 45.40(3) "determine",
45.48(3)–(4), 45.51(5)–(6), 45.58, 45.59, 45.61, Section X rr 45.63–45.66);
S.I. 2025/106 r 10 (r 45.62(2) medical report fees uprated, with the
transitional r 2(1) modelled in `Disbursements.lean`).

PD 45 (not on legislation.gov.uk): the current page
<https://www.justice.gov.uk/courts/procedure-rules/civil/rules/part45-fixed-costs/practice-direction-45-fixed-costs>
(gov.uk's CPR link redirects to it) still has the footer "Updated: Thursday,
28 March 2024" but includes the 171st PD Update (1 October 2024: Table 1
Section D omitted, Table 15A para (3) omitted, Table 17 £500 inserted).
Every figure in Tables 1–17 and Section II is as on that page. The PD
Update making documents 172nd–199th listed on the justice.gov.uk civil page
(to December 2026) contain no amendment to PD 45, so the April 2024 figures
remain current.
-/

namespace CPR
namespace Part45

open Date Part02

/-- `pounds n` is £`n` in pence. -/
def pounds (n : Nat) : Nat := n * 100

/-- `rate`% of `x`, rounded down to the penny. -/
def pctOf (rate x : Nat) : Nat := x * rate / 100

/-! ## r 45.1: scope -/

/-- The facts that decide whether fixed costs bind the court (r 45.1(3)). -/
structure Scope where
  /-- r 45.1(3)(a): the claim is one to which Section IV, VI, VII or VIII applies. -/
  fixedCostsSection : Bool
  /-- r 45.1(3)(b): the parties agree or the court orders that a party is
  entitled to costs. -/
  entitledToCosts : Bool
  /-- r 45.1(3): the paying and the receiving party have **each expressly**
  agreed that Part 45 should not apply. -/
  bothExpresslyDisapplied : Bool
  deriving DecidableEq, Repr

/-- r 45.1(3): the court may only award the fixed costs of the applicable
Section and table, "neither more nor less" (subject to r 44.5 and to the
rules of Part 45 that allow, disallow, increase or reduce costs). -/
abbrev fixedCostsBind (s : Scope) : Prop :=
  s.fixedCostsSection = true ∧ s.entitledToCosts = true ∧ s.bothExpresslyDisapplied = false

/-- r 45.1(3): when fixed costs bind, an award of `amount` is permissible
only if it equals the fixed costs `fixed` (as adjusted by the Part 45 rules
that the caller has already applied). -/
abbrev awardPermissible (s : Scope) (fixed amount : Nat) : Prop :=
  fixedCostsBind s → amount = fixed

/-- r 45.1(3): one party's agreement to disapply Part 45 is not enough. -/
theorem oneSidedAgreement_doesNotDisapply (s : Scope) (h1 : s.fixedCostsSection = true)
    (h2 : s.entitledToCosts = true) (h3 : s.bothExpresslyDisapplied = false)
    (fixed amount : Nat) (hne : amount ≠ fixed) : ¬ awardPermissible s fixed amount :=
  fun h => hne (h ⟨h1, h2, h3⟩)

/-- r 45.1(4)–(6): facts that take a claim outside Sections VI–VIII. -/
structure Exclusions where
  /-- r 45.1(4): the claim or counterclaim relates, in whole or in part, to a
  residential property or dwelling ... -/
  residential : Bool
  /-- ... and includes a claim or counterclaim for possession, -/
  possession : Bool
  /-- ... disrepair, -/
  disrepair : Bool
  /-- ... or unlawful eviction, -/
  unlawfulEviction : Bool
  /-- ... save where it arises from a boundary dispute. -/
  boundaryDispute : Bool
  /-- r 45.1(5): the residential part has been concluded or discontinued. -/
  residentialPartConcluded : Bool
  /-- r 45.1(6): a party is a protected party. -/
  protectedParty : Bool
  deriving DecidableEq, Repr

/-- r 45.1(4)–(5): Sections VI and VII do not apply. -/
def Exclusions.excludesVIandVII (x : Exclusions) : Bool :=
  (x.residential && (x.possession || x.disrepair || x.unlawfulEviction) && !x.boundaryDispute)
    || x.protectedParty

/-- r 45.1(6): Section VIII does not apply. -/
def Exclusions.excludesVIII (x : Exclusions) : Bool := x.protectedParty

/-- r 45.1(5): concluding or discontinuing the residential part does not
bring the remainder of the claim back into Sections VI and VII. -/
theorem residentialExclusion_survives_conclusion (x : Exclusions) :
    ({ x with residentialPartConcluded := true } : Exclusions).excludesVIandVII
      = x.excludesVIandVII := rfl

/-- r 45.1(4): a boundary dispute about a dwelling stays within Sections VI–VII
(absent a protected party). -/
theorem boundaryDispute_not_excluded (x : Exclusions) (hb : x.boundaryDispute = true)
    (hp : x.protectedParty = false) : x.excludesVIandVII = false := by
  simp [Exclusions.excludesVIandVII, hb, hp]

/-- r 45.1(10): Part 45 does not apply to costs of or in connection with
inquest proceedings. -/
def appliesToCosts (inquestCosts : Bool) : Bool := !inquestCosts

/-- The two versions of the tables relevant to r 45.1(8)–(9). -/
inductive TableVersion
  /-- The tables as they stood before the amendments in force on 6 April 2024. -/
  | before6April2024
  /-- The tables as amended with effect from 6 April 2024 (the figures
  formalised in this Part). -/
  | from6April2024
  deriving DecidableEq, Repr

/-- 6 April 2024: the date the amended Tables 12, 14 and 15 came into force. -/
def april2024 : Date := Date.ofYMD 2024 4 6

/-- r 45.1(8)–(9): which version of table number `table` applies, given
the issue date and the date of the order for costs.

(8): a reference to a table amount is to the amount applicable on the date
proceedings are issued, whatever later amendments are made. (9): but for
the amendments to Tables 12, 14 and 15 in force on 6 April 2024, the
amended amounts also apply to any order for costs made **after** that date
in a claim issued before it.

Modelling choice: only the April 2024 amendment is modelled. As at
14 December 2026, r 45.1(9) still names only the 6 April 2024 amendment, and
the only later PD 45 amendment (171st PD Update, 1 October 2024) changed no
figure in Tables 2–16 (it omitted Table 1 Section D and Table 15A(3) and
added Table 17), so no later version is needed for the formalised tables.
"After that date" is read strictly: an order made on 6 April 2024 itself in an earlier claim uses the earlier figures. A claim
issued on or after 6 April 2024 uses the amended tables. -/
def tableVersion (table : Nat) (issued orderMade : Date) : TableVersion :=
  if april2024.num ≤ issued.num then .from6April2024
  else if (table = 12 ∨ table = 14 ∨ table = 15) ∧ april2024.num < orderMade.num then
    .from6April2024
  else .before6April2024

/-- A fast-track claim issued on 2 January 2024 with a costs order on
10 April 2024 uses the amended Table 12 ... -/
example : tableVersion 12 (Date.ofYMD 2024 1 2) (Date.ofYMD 2024 4 10) = .from6April2024 := by
  decide
/-- ... but the Table 2 commencement costs as at issue. -/
example : tableVersion 2 (Date.ofYMD 2024 1 2) (Date.ofYMD 2024 4 10) = .before6April2024 := by
  decide
/-- An order on 6 April 2024 itself is not "after that date". -/
example : tableVersion 14 (Date.ofYMD 2024 1 2) (Date.ofYMD 2024 4 6) = .before6April2024 := by
  decide

/-- r 45.1(8)–(9): a claim issued on or after 6 April 2024 always uses the
amended tables, whatever the table and order date. -/
theorem tableVersion_after_issue (t : Nat) (issued order : Date)
    (h : april2024.num ≤ issued.num) : tableVersion t issued order = .from6April2024 := by
  simp [tableVersion, h]

/-! ## r 45.2: VAT

Where appropriate VAT may be recovered in addition to the fixed costs in
rr 45.8 and 45.15A and in Sections IV, VI, VII, VIII and X; every fixed
cost in those Sections is net of VAT. In this formalisation every amount is
net of VAT. -/

/-- r 45.2: fixed costs plus VAT at `ratePercent`% (when VAT is
"appropriate", e.g. the receiving party cannot recover input tax). -/
def withVAT (net ratePercent : Nat) : Nat := net + pctOf ratePercent net

/-! ## r 45.3 and PD 45 Section II: London weighting -/

/-- PD 45 Section II: the County Court hearing centres whose areas attract
London weighting. -/
inductive LondonCentre
  -- within London
  | barnet | brentford | centralLondon | clerkenwellAndShoreditch | edmonton | ilford
  | mayorsAndCityOfLondon | romford | wandsworth | willesden
  -- outside London
  | bromley | croydon | dartford | uxbridge
  deriving DecidableEq, Repr

/-- All fourteen hearing centres listed in PD 45 Section II. -/
def LondonCentre.all : List LondonCentre :=
  [.barnet, .brentford, .centralLondon, .clerkenwellAndShoreditch, .edmonton, .ilford,
   .mayorsAndCityOfLondon, .romford, .wandsworth, .willesden,
   .bromley, .croydon, .dartford, .uxbridge]

/-- The facts for r 45.3(1). `none` means not within any listed area. -/
structure LondonFacts where
  /-- (a) the area (if any) in which the receiving party lives, works or
  carries on business. -/
  receivingParty : Option LondonCentre
  /-- (b) the area (if any) in which the legal representative with conduct
  of the litigation practises. -/
  legalRepresentative : Option LondonCentre
  deriving DecidableEq, Repr

/-- r 45.3(1): both conditions. (The areas need not be the same area.) -/
def LondonFacts.qualifies (f : LondonFacts) : Bool :=
  f.receivingParty.isSome && f.legalRepresentative.isSome

/-- r 45.3: London weighting is 12.5% of the fixed costs, excluding
disbursements (r 45.3(2)), in Sections IV, VI, VII and VIII. -/
def londonWeighting (f : LondonFacts) (fixedCostsExDisbursements : Nat) : Nat :=
  if f.qualifies then fixedCostsExDisbursements * 125 / 1000 else 0

/-- r 45.3: a London party with a provincial solicitor gets no weighting. -/
example : londonWeighting ⟨some .centralLondon, none⟩ (pounds 10000) = 0 := by decide
/-- r 45.3: £10,000 of fixed costs attracts £1,250. -/
example : londonWeighting ⟨some .croydon, some .centralLondon⟩ (pounds 10000) = pounds 1250 := by
  decide

/-- r 45.3: London weighting never exceeds one eighth of the fixed costs. -/
theorem londonWeighting_le (f : LondonFacts) (x : Nat) : londonWeighting f x * 8 ≤ x := by
  unfold londonWeighting; split <;> omega

/-! ## r 45.4: litigants in person -/

/-- r 45.4(2)(a)(i): a litigant in person throughout the claim recovers at
most two-thirds of the FRC a represented party would have had (except
disbursements). -/
def lipThroughoutCap (frcIfRepresented : Nat) : Nat := frcIfRepresented * 2 / 3

/-- One stage of Table 12, 14 or 15 for r 45.4. -/
structure LipStage where
  /-- The FRC specified in the table for this stage. -/
  amount : Nat
  /-- r 45.4(2)(b)(i): the stage provides only for a fixed sum. -/
  fixedSum : Bool
  /-- r 45.4(2)(a)(ii): the party was a litigant in person for any period
  of the stage. -/
  litigantInPerson : Bool
  /-- For such a stage, the costs the litigant in person would recover under
  r 46.5 (to be capped). -/
  lipEntitlement : Nat
  deriving DecidableEq, Repr

/-- r 45.4(2)(a)(ii)–(iii), (b): the stage-by-stage allowance. `lastLip` is
the table figure for the last stage at which the party was a litigant in
person (0 if none yet).

Modelling choice: in (a)(ii) "the costs so specified" is the table figure
for that stage; in (b)(ii) the deduction is the table figure for the last
earlier stage in which the party was a litigant in person, or nothing if
there was none. -/
def lipStageAllowances : List LipStage → Nat → Nat
  | [], _ => 0
  | s :: rest, lastLip =>
    if s.litigantInPerson then
      min s.lipEntitlement (s.amount * 2 / 3) + lipStageAllowances rest s.amount
    else
      (if s.fixedSum then s.amount else s.amount - lastLip) + lipStageAllowances rest lastLip

/-- r 45.4(2): the costs allowed. `frcIfRepresented` is the FRC for the
whole claim had the party been represented throughout. (a)(i) caps a
litigant in person throughout at two-thirds; the proviso to (a)(iii) caps
the total at the represented figure. -/
def lipAllowed (stages : List LipStage) (frcIfRepresented : Nat) : Nat :=
  if stages.all (·.litigantInPerson) then
    min (lipStageAllowances stages 0) (lipThroughoutCap frcIfRepresented)
  else min (lipStageAllowances stages 0) frcIfRepresented

/-- r 45.4: a party who was ever a litigant in person never recovers more
than a represented party would have. -/
theorem lipAllowed_le (stages : List LipStage) (frc : Nat) : lipAllowed stages frc ≤ frc := by
  unfold lipAllowed lipThroughoutCap; split <;> omega

/-- r 45.4(2)(a)(i): a litigant in person throughout never recovers more
than two-thirds. -/
theorem lipThroughout_le (stages : List LipStage) (frc : Nat)
    (h : stages.all (·.litigantInPerson) = true) : lipAllowed stages frc * 3 ≤ frc * 2 := by
  unfold lipAllowed lipThroughoutCap; simp only [h, ↓reduceIte]; omega

/-- r 45.4: a claimant acting in person to stage A (table figure £3,000,
claiming £2,500 under r 46.5) who then instructs solicitors for stage B
(cumulative table figure £5,000): stage A is capped at £2,000, stage B gives
£5,000 − £3,000 = £2,000, and the total is £4,000. -/
example : lipAllowed [⟨pounds 3000, false, true, pounds 2500⟩, ⟨pounds 5000, false, false, 0⟩]
    (pounds 5000) = pounds 4000 := by decide

/-! ## r 45.5: more than one claimant -/

/-- r 45.5(4)–(5): where the court orders paragraph (4) to apply, the
claimants share one set of fixed costs: the allowable costs plus 25% of
them for each additional claimant (London weighting is added separately,
r 45.5(7)). `allowable` excludes disbursements, r 36.24 additional costs
and r 45.13(2) increases (r 45.5(6)). -/
def jointClaimantCosts (allowable claimants : Nat) : Nat :=
  allowable + (claimants - 1) * pctOf 25 allowable

/-- r 45.5(4)–(5): three claimants with allowable costs of £8,000 share
£8,000 + 2 × £2,000 = £12,000. -/
example : jointClaimantCosts (pounds 8000) 3 = pounds 12000 := by decide

/-- r 45.5(4): one set with uplifts never exceeds separate sets of the same
amount for each claimant. -/
theorem jointClaimantCosts_le_separate (a n : Nat) (h : 1 ≤ n) :
    jointClaimantCosts a n ≤ n * a := by
  unfold jointClaimantCosts pctOf
  have : (n - 1) * (a * 25 / 100) ≤ (n - 1) * a :=
    Nat.mul_le_mul_left _ (by omega)
  have : n * a = a + (n - 1) * a := by
    cases n with
    | zero => omega
    | succ k => simp [Nat.succ_mul, Nat.add_comm]
  omega

/-- r 45.5(8): the share of a percentage increase (`pct`%, e.g. under
r 36.24(5) or r 45.13(2)) for one entitled claimant: the percentage applied
to the claimant's proportion (1 / `total`) of the joint amount. -/
def apportionedIncrease (pct jointAmount total : Nat) : Nat :=
  jointAmount * pct / 100 / total

/-- r 45.5(8): the entitled claimants' shares together never exceed the
percentage of the whole joint amount. -/
theorem apportionedIncrease_total_le (pct joint total entitled : Nat) (h : entitled ≤ total) :
    entitled * apportionedIncrease pct joint total ≤ joint * pct / 100 := by
  unfold apportionedIncrease
  exact Nat.le_trans (Nat.mul_le_mul_right _ h) (Nat.mul_div_le _ _)

/-- r 45.5(8): two of four joint claimants entitled to a 50% increase on a
£12,000 joint figure each get 50% of £3,000 = £1,500. -/
example : apportionedIncrease 50 (pounds 12000) 4 = pounds 1500 := by decide

/-! ## r 45.6(1): defendants' costs

r 45.6(1): where the court orders costs in favour of a defendant in a
Section VI, VII or VIII case, the allowable costs are the fixed costs of
that Section and the Section IX disbursements. r 45.6(2)–(3) (what
"damages" means for a defendant) is in `Tracks.lean`. -/

/-- r 45.6(1): a defendant's allowable costs. -/
def defendantCosts (fixedCosts disbursements : Nat) : Nat := fixedCosts + disbursements

/-! ## r 45.7: counterclaims -/

/-- r 45.7(1): the rules applied to a counterclaim as if it were a claim in
a Section VI or VII case: rr 45.5, 45.6, 45.9–45.13, 45.43, 45.45, 45.46,
45.49 and 45.50.

[QA r45-7-1] r 45.7(1) printed "49.50" (a slip in S.I. 2023/572 Sch 3 as
made) until S.I. 2026/97 r 5(1) substituted "45.50" from 6 April 2026; the
list reads it as r 45.50. justice.gov.uk still prints "45.46, 45.49 and
49.50 shall apply as if the counterclaim were a claim". -/
def counterclaimRules : List String :=
  ["45.5", "45.6", "45.9", "45.10", "45.11", "45.12", "45.13", "45.43", "45.45", "45.46",
   "45.49", "45.50"]

/-- r 45.7(2): no costs are allowable under r 45.7 where the only remedy the
counterclaimant seeks is also a defence to the claim. -/
def counterclaimCostsAllowable (onlyRemedyIsDefence : Bool) : Bool := !onlyRemedyIsDefence

/-- r 45.7(3): in an RTA Protocol claim with a counterclaim not including a
personal injury claim, the order is for one half of the applicable Type A
and Type B costs in Table 10. Table 10 prints Type A £250 and Type B £250
in both value columns, so this is always £250. -/
def rtaNonPICounterclaimCosts : Nat := (pounds 250 + pounds 250) / 2

example : rtaNonPICounterclaimCosts = pounds 250 := by decide

/-! ## rr 45.9–45.12: claims for more than fixed recoverable costs -/

/-- The facts for an application to exceed the FRC under r 45.9 or r 45.10. -/
structure EscapeApplication where
  /-- The fixed recoverable costs (excluding disbursements). -/
  frc : Nat
  /-- r 45.9(1): there are exceptional circumstances making it appropriate. -/
  exceptional : Bool
  /-- r 45.10(1)(a): a party or a witness for the party is vulnerable. -/
  vulnerable : Bool
  /-- r 45.10(1)(b): that vulnerability required additional work. -/
  additionalWork : Bool
  /-- r 45.10(1)(c): the amount by which the claim exceeds the FRC by reason
  of that additional work alone (pence). -/
  excessFromVulnerabilityWork : Nat
  deriving DecidableEq, Repr

/-- r 45.9(1): the exceptional-circumstances gate. -/
abbrev r45_9Gate (a : EscapeApplication) : Prop := a.exceptional = true

/-- r 45.10(1): the vulnerability gate: the extra work caused by the
vulnerability alone must make the claim at least 20% greater than the FRC. -/
abbrev r45_10Gate (a : EscapeApplication) : Prop :=
  a.vulnerable = true ∧ a.additionalWork = true ∧ a.frc * 20 ≤ a.excessFromVulnerabilityWork * 100

/-- rr 45.9(2), 45.10(2): when the court may summarily assess the costs or
order a detailed assessment. -/
abbrev mayAssessAboveFRC (a : EscapeApplication) : Prop := r45_9Gate a ∨ r45_10Gate a

/-- r 45.10(1)(c) at the boundary: FRC £10,000; vulnerability work adding
£1,999.99 is not enough, £2,000 is. -/
example : ¬ r45_10Gate ⟨pounds 10000, false, true, true, pounds 2000 - 1⟩ := by decide
example : r45_10Gate ⟨pounds 10000, false, true, true, pounds 2000⟩ := by decide

/-- r 45.11: the amount payable after an assessment under r 45.9(2) or
r 45.10(2), where `assessed` excludes VAT. If the assessment is less than
20% greater than the FRC, the claiming party is paid the lesser of the FRC
and the assessed costs.

Modelling choice: if the assessment reaches 120% of the FRC, r 45.11 does
not apply and the assessed sum is payable. -/
def escapeOutcome (frc assessed : Nat) : Nat :=
  if assessed * 100 < frc * 120 then min frc assessed else assessed

/-- r 45.11: an escape attempt never produces a sum strictly between the
FRC and 120% of the FRC: either the party gets no more than the FRC, or
at least 120% of it. -/
theorem escapeOutcome_no_middle (frc assessed : Nat) :
    escapeOutcome frc assessed ≤ frc ∨ frc * 120 ≤ escapeOutcome frc assessed * 100 := by
  unfold escapeOutcome; split <;> omega

/-- r 45.11(2): falling short of the 20% margin, the party never gets more
than the FRC. -/
theorem escapeOutcome_le_frc (frc assessed : Nat) (h : assessed * 100 < frc * 120) :
    escapeOutcome frc assessed ≤ frc := by
  unfold escapeOutcome; simp only [h, ↓reduceIte]; omega

/-- r 45.11(2)(b): an assessment below the FRC is what is paid, so a party
who applies to exceed the FRC can end up with less than the FRC. -/
theorem escapeOutcome_below_frc (frc assessed : Nat) (h : assessed ≤ frc) :
    escapeOutcome frc assessed = assessed := by
  unfold escapeOutcome; split <;> omega

/-- r 45.11 at the boundary: with FRC of £10,000, an assessment of £11,999.99
gives £10,000 and an assessment of £12,000 gives £12,000. -/
example : escapeOutcome (pounds 10000) (pounds 12000 - 1) = pounds 10000 := by decide
example : escapeOutcome (pounds 10000) (pounds 12000) = pounds 12000 := by decide

/-- r 45.12(2): the orders the court may make about the costs of the
costs-only proceedings or detailed assessment where the r 45.9 / 45.10
criteria are not met (r 45.12(1)) or r 45.11 applies. -/
inductive AssessmentCostsOrder
  /-- (i) no order as to those costs. -/
  | noOrder
  /-- (ii) some or all of those costs to be paid by the party making the claim. -/
  | payableByClaimingParty
  deriving DecidableEq, Repr

/-- r 45.12: when those options are open. -/
abbrev r45_12Applies (a : EscapeApplication) (assessed : Option Nat) : Prop :=
  ¬ mayAssessAboveFRC a ∨ (∃ x, assessed = some x ∧ x * 100 < a.frc * 120)

/-! ## r 45.13: unreasonable behaviour -/

/-- A costs entitlement split into the parts r 45.13(3)(b) distinguishes
(all net of VAT). -/
structure CostsBreakdown where
  /-- Fixed recoverable costs otherwise payable. -/
  frc : Nat
  /-- Additional amounts under r 36.17 or r 36.24 (in `CPR.Part36`:
  `Part36.JudgmentFacts.additional` for the r 36.17(4)(d) additional amount
  and `Part36.additionalCosts` for the r 36.24(5) additional costs). -/
  part36Additional : Nat
  /-- Disbursements. -/
  disbursements : Nat
  deriving DecidableEq, Repr

/-- The total before any r 45.13 adjustment. -/
def CostsBreakdown.total (c : CostsBreakdown) : Nat := c.frc + c.part36Additional + c.disbursements

/-- r 45.13(1): costs in favour of a party who behaved unreasonably reduced by
50% of the FRC otherwise payable (not of VAT, Part 36 additions or
disbursements, r 45.13(3)(b)). -/
def CostsBreakdown.reducedForUnreasonableness (c : CostsBreakdown) : Nat :=
  c.total - pctOf 50 c.frc

/-- r 45.13(2): costs against a party who behaved unreasonably increased by
50% of the FRC otherwise payable. -/
def CostsBreakdown.increasedForUnreasonableness (c : CostsBreakdown) : Nat :=
  c.total + pctOf 50 c.frc

/-- r 45.13(3)(a): "unreasonable behaviour is conduct for which there is no
reasonable explanation". -/
abbrev unreasonable (reasonableExplanationExists : Bool) : Prop :=
  reasonableExplanationExists = false

/-- r 45.13(3)(b)(ii): the 50% adjustment is the same whatever the Part 36
additional amount; it only ever moves the total by half the FRC. -/
theorem unreasonable_adjustment_ignores_part36 (c : CostsBreakdown) (extra : Nat) :
    ({ c with part36Additional := c.part36Additional + extra } : CostsBreakdown).increasedForUnreasonableness
      = c.increasedForUnreasonableness + extra := by
  simp only [CostsBreakdown.increasedForUnreasonableness, CostsBreakdown.total]; omega

/-- r 45.13(1): the reduction never touches disbursements or Part 36 sums. -/
theorem reduction_keeps_non_frc (c : CostsBreakdown) :
    c.part36Additional + c.disbursements ≤ c.reducedForUnreasonableness := by
  simp only [CostsBreakdown.reducedForUnreasonableness, CostsBreakdown.total, pctOf]; omega

/-- r 45.13: with FRC of £10,000, a Part 36 additional amount of £1,000 and
disbursements of £500, the costs are reduced to £6,500 or increased to
£16,500. -/
example : (CostsBreakdown.mk (pounds 10000) (pounds 1000) (pounds 500)).reducedForUnreasonableness
    = pounds 6500 := by decide
example : (CostsBreakdown.mk (pounds 10000) (pounds 1000) (pounds 500)).increasedForUnreasonableness
    = pounds 16500 := by decide

/-! ## r 45.14: reallocation and reassignment of complexity band -/

/-- r 45.14(1)–(2): on reallocation to a different track (or reassignment
to a different band) the costs are those of the new track (band) as if the
claim had been there from the outset. `costsFor` gives the fixed costs
under each track's table for the claim's actual history.

[QA r27-15-1-r45-14] r 45.14(1) and (2) end "as if the claim been allocated
to that track at the outset" and "as if the claim been assigned to that band
at the outset"; "had" is missing. The model reads "had been". -/
def costsOnReallocation {α : Type} (costsFor : α → Nat) (_original new : α) : Nat :=
  costsFor new

/-- r 45.14: the original track or band is irrelevant to the costs. -/
theorem reallocation_forgets_original {α : Type} (f : α → Nat) (o o' n : α) :
    costsOnReallocation f o n = costsOnReallocation f o' n := rfl

/-- r 45.14(1): a claim reallocated from the fast track to the intermediate
track has intermediate-track costs throughout. -/
example (f : Track → Nat) :
    costsOnReallocation f .fast .intermediate = f .intermediate := rfl

/-! ## r 45.15: Part 36 -/

/-- **r 36.1(3), r 36.22(1)**: in a case to which Section VI, VII or VIII of
this Part applies, outside the RTA and EL/PL Protocols' Stage 3 Procedure,
Part 36 offers are governed by Section II of Part 36 (rr 36.22–36.24). -/
theorem part36_sectionII_governs :
    Part36.Regime.section { part45FixedCosts := true, stage3Procedure := false } = .fixedCosts := rfl

/-- What has happened under Part 36 in a Section VI, VII or VIII case, with
the facts that r 36.23 or r 36.24 then works on. -/
inductive Part36Event
  | none
  /-- r 45.15(a): a Part 36 offer is accepted. -/
  | offerAccepted (a : Part36.FixedAcceptance)
  /-- r 45.15(b): judgment is entered. -/
  | judgmentEntered (j : Part36.FixedJudgment)

/-- r 45.15(b): upon judgment being entered, the claimant fails to obtain a
judgment more advantageous than the defendant's Part 36 offer (r 36.17(1)(a),
compared as in r 36.17(2)). -/
def Part36Event.claimantFailsToBeatDefendantOffer : Part36Event → Bool
  | .judgmentEntered j => j.facts.offeror == .defendant && j.facts.comparison.failsToBeat
  | _ => false

/-- Which rule governs the costs. -/
inductive GoverningRule
  | relevantSection
  | rule36_23
  | rule36_24
  deriving DecidableEq, Repr

/-- r 45.15: in a Section VI, VII or VIII case, (a) where a Part 36 offer is
accepted r 36.23 applies instead of the relevant Section, and (b) where upon
judgment the claimant fails to obtain a judgment more advantageous than the
defendant's Part 36 offer, r 36.24 applies instead of the relevant Section.

[QA r45-15-b] r 45.15(b) is printed "rule 36.24 apples instead of the
relevant Section"; the model reads it as "applies".

r 45.15 itself names no other judgment; for those the result is
`relevantSection` (r 36.24(3)–(5), on a claimant's offer, apply by force of
r 36.22 and r 36.24 themselves). -/
def governingRule (e : Part36Event) : GoverningRule :=
  match e with
  | .none => .relevantSection
  | .offerAccepted _ => .rule36_23
  | .judgmentEntered _ => if e.claimantFailsToBeatDefendantOffer then .rule36_24 else .relevantSection

/-- r 45.15: the costs position where r 36.23 or r 36.24 applies instead of
the relevant Section (`Part36.FixedAcceptance.outcome`,
`Part36.FixedJudgment.outcome`, over the fixed-costs table `t`); `none`
where r 45.15 leaves the relevant Section to govern. -/
def part36Outcome (t : Part36.FixedTable) (e : Part36Event) : Option Part36.FixedOutcome :=
  match e with
  | .none => none
  | .offerAccepted a => some (a.outcome t)
  | .judgmentEntered j => if e.claimantFailsToBeatDefendantOffer then some (j.outcome t) else none

/-- r 45.15 with r 36.17(2): a judgment exactly equal to the defendant's
money offer is not more advantageous, so r 36.24 governs. -/
theorem equal_judgment_rule36_24 (j : Part36.FixedJudgment) (x : Nat)
    (hd : j.facts.offeror = .defendant) (hc : j.facts.comparison = .ofMoney x x) :
    governingRule (.judgmentEntered j) = .rule36_24 := by
  simp [governingRule, Part36Event.claimantFailsToBeatDefendantOffer, hd, hc,
    Part36.equal_fails_to_beat]

/-- r 45.15(b) with r 36.24(2), (9): where r 36.24 governs because the
claimant failed to beat the defendant's offer, and no exclusion or Protocol
offer is in play, the claimant's and the defendant's fixed costs together
are the fixed costs at judgment. -/
theorem rule36_24_split (t : Part36.FixedTable) (j : Part36.FixedJudgment)
    (hp : j.protocolOfferNotBeaten = false) (hd : j.facts.offeror = .defendant)
    (hb : j.facts.comparison.failsToBeat = true) (he : j.facts.exclusions = {})
    (hu : j.facts.unjust.defendantOrder = false) (hle : j.facts.expiry ≤ j.judgmentDay) :
    ∃ o, part36Outcome t (.judgmentEntered j) = some o ∧
      o.claimant + o.defendant = t.at_ j.judgmentDay j.amount := by
  have hf : (Part36Event.judgmentEntered j).claimantFailsToBeatDefendantOffer = true := by
    simp [Part36Event.claimantFailsToBeatDefendantOffer, hd, hb]
  refine ⟨j.outcome t, by simp only [part36Outcome, hf, ite_true], ?_⟩
  exact Part36.fixed_defendant_split t j hp j.facts.expiry
    (Part36.JudgmentFacts.defendant_offer_not_beaten _ hd hb he hu) hle

/-- r 45.15(b): the claimant recovers £9,999.99 against the defendant's offer
of £10,000 (relevant period ending 29 January 2024): r 36.24 applies. -/
example : governingRule (.judgmentEntered
    { facts := { offeror := .defendant, expiry := Date.ofYMD 2024 1 29,
                 comparison := .ofMoney 999999 1000000, moneyAward := some 999999 },
      judgmentDay := Date.ofYMD 2024 9 1, amount := 999999 }) = .rule36_24 := by decide

/-- ... and with £10,000.01 the claimant has beaten it: r 45.15 leaves the
relevant Section to govern. -/
example : governingRule (.judgmentEntered
    { facts := { offeror := .defendant, expiry := Date.ofYMD 2024 1 29,
                 comparison := .ofMoney 1000001 1000000, moneyAward := some 1000001 },
      judgmentDay := Date.ofYMD 2024 9 1, amount := 1000001 }) = .relevantSection := by decide

/-- r 45.15(a): any accepted Part 36 offer brings in r 36.23. -/
example (a : Part36.FixedAcceptance) : governingRule (.offerAccepted a) = .rule36_23 := rfl

/-! ## r 45.15A and Table 15A: restoration proceedings -/

/-- Table 15A(1): fixed costs (inclusive of any advocate's fees) for the
separate proceedings to restore a defendant company to the register:
£1,280. -/
def table15A : Nat := pounds 1280

/-- Table 15A(2): the disbursements allowed. -/
inductive RestorationDisbursement
  /-- (a) fees of the Government Legal Department or the solicitors to the
  Duchy of Lancaster or the Duchy of Cornwall. -/
  | bonaVacantiaSolicitorFees
  /-- (b) court fees. -/
  | courtFees
  /-- (c) the disc fee. -/
  | discFee
  /-- (d) any adjournment fee. -/
  | adjournmentFee
  deriving DecidableEq, Repr

/-- r 45.15A(2): restoration costs are recoverable only if restoration was
necessary and the claimant succeeded and obtained costs against that
defendant. -/
def restorationCosts (necessary succeededWithCosts : Bool)
    (disbursements : List (RestorationDisbursement × Nat)) : Nat :=
  if necessary && succeededWithCosts then table15A + (disbursements.map (·.2)).sum else 0

/-- r 45.15A(3) (inserted 1 October 2024 by S.I. 2024/839 r 11(4)) and
r 45.2: where appropriate, VAT at `vatPercent`% may be recovered in addition
on the Table 15A fixed costs and on each allowable disbursement. -/
def restorationCostsWithVAT (necessary succeededWithCosts : Bool)
    (disbursements : List (RestorationDisbursement × Nat)) (vatPercent : Nat) : Nat :=
  withVAT (restorationCosts necessary succeededWithCosts disbursements) vatPercent

/-- r 45.15A(3): VAT never reduces what is recoverable. -/
theorem restorationCosts_le_withVAT (n s : Bool) (ds : List (RestorationDisbursement × Nat))
    (v : Nat) : restorationCosts n s ds ≤ restorationCostsWithVAT n s ds v := by
  unfold restorationCostsWithVAT withVAT; omega

/-- r 45.15A: £1,280 plus a £50 court fee, with VAT at 20%, comes to £1,596. -/
example : restorationCostsWithVAT true true [(.courtFees, pounds 50)] 20 = pounds 1596 := by
  decide

/-! ## Section X: fixed costs determination (rr 45.63–45.66) -/

/-- Minutes since the epoch of an `Instant`. -/
def Instant.minutes (i : Part06.Instant) : Nat := i.date.num * 1440 + i.minute

/-- r 45.63(2): Precedent U must be filed and served **no later than 24 hours
before the time fixed for the hearing**. -/
abbrev precedentUInTime (filedAndServed hearing : Part06.Instant) : Prop :=
  Instant.minutes filedAndServed + 24 * 60 ≤ Instant.minutes hearing

/-- Hearing at 10.00 on Wednesday 15 May 2024: Precedent U served at 10.00
the day before is in time, at 10.01 it is not. -/
example : precedentUInTime (Part06.Instant.at (Date.ofYMD 2024 5 14) 10 0)
    (Part06.Instant.at (Date.ofYMD 2024 5 15) 10 0) := by decide
example : ¬ precedentUInTime (Part06.Instant.at (Date.ofYMD 2024 5 14) 10 1)
    (Part06.Instant.at (Date.ofYMD 2024 5 15) 10 0) := by decide

/-- r 45.63(3)(b), r 45.64(9): the costs of a determination (or a hearing
after a r 45.64 determination) are treated as those of an interim
application under r 45.8 (Table 1, in `Tracks.lean`). -/
def determinationCostsTreatedAsInterim : Bool := true

/-- Table 17 (r 45.64(4)(d)): the costs the court may allow for a fixed
costs determination where all issues except costs are agreed: £500, plus
any court fee. -/
def table17 : Nat := pounds 500

/-- r 45.64(2)–(3): how the application is made. -/
inductive DeterminationRoute
  /-- (2) in the existing proceedings, under Part 23 as modified. -/
  | part23InProceedings
  /-- (3) by costs-only proceedings under r 46.14 as modified. -/
  | costsOnlyProceedings
  deriving DecidableEq, Repr

/-- r 45.64(2)–(3). -/
def determinationRoute (proceedingsStarted : Bool) : DeterminationRoute :=
  if proceedingsStarted then .part23InProceedings else .costsOnlyProceedings

/-- r 45.64(4)(b): evidence in response is in time if filed and served within
21 days of service of the application (proceedings started) or of filing
the acknowledgment of service (not started). -/
abbrev responseInTime (cal : Calendar) (trigger response : Date) : Prop :=
  withinDaysAfter cal 21 trigger response

/-- r 45.64(6)(a): a request for a hearing must be made within 21 days of
service of the notice; otherwise the determination binds. -/
abbrev hearingRequestInTime (cal : Calendar) (noticeServed request : Date) : Prop :=
  withinDaysAfter cal 21 noticeServed request

/-- r 45.64(7): the court gives at least 14 days' notice of the hearing. -/
abbrev hearingNoticeSufficient (cal : Calendar) (notice hearing : Date) : Prop :=
  atLeastDaysBefore cal 14 hearing notice

/-- r 45.64(6)(a): the last day for requesting a hearing after notice served
on Monday 3 June 2024 is Monday 24 June 2024. -/
example : hearingRequestInTime Calendar.englandWales (Date.ofYMD 2024 6 3) (Date.ofYMD 2024 6 24) ∧
    ¬ hearingRequestInTime Calendar.englandWales (Date.ofYMD 2024 6 3) (Date.ofYMD 2024 6 25) := by
  decide

/-- r 45.64(8): the requesting party must be ordered to pay the costs of the
hearing unless it achieves an adjustment in its own favour of at least 20%
of the sum determined under r 45.64(5). -/
def requestingPartyMustPay (determined adjustmentInOwnFavour : Nat) : Bool :=
  adjustmentInOwnFavour * 100 < determined * 20

/-- r 45.64(8) at the boundary: on £5,000 determined, an adjustment of
£999.99 leaves the requesting party paying; £1,000 does not. -/
example : requestingPartyMustPay (pounds 5000) (pounds 1000 - 1) = true := by decide
example : requestingPartyMustPay (pounds 5000) (pounds 1000) = false := by decide

/-- r 45.64(8): an unchanged determination always carries the costs
consequence (if anything was determined). -/
theorem noAdjustment_pays (determined : Nat) (h : 0 < determined) :
    requestingPartyMustPay determined 0 = true := by
  simp only [requestingPartyMustPay, decide_eq_true_eq]; omega

/-- r 45.65: where a party seeks an assessment under r 45.9, r 45.10 or
r 45.50(3) it must notify the court, which may direct assessment alongside
the fixed costs determination (structural). -/
structure AssessmentNotice where
  /-- The rule under which an assessment is sought. -/
  rule : String
  notifiedCourt : Bool
  deriving DecidableEq, Repr

/-- r 45.66: Part 36 does not apply to any determination under Section X. -/
def part36AppliesToDetermination : Bool := false

end Part45
end CPR
