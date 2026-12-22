import CPR.Part02.Time

/-!
# CPR Part 45, Sections II and III: commencement, entry of judgment, enforcement; HMRC claims

Sources: Part 45 on legislation.gov.uk (up to date to 14 December 2026),
compared with the justice.gov.uk Part 45 page ("Updated: Saturday, 6 April
2024"), and PD 45 Tables
2–9 (page "Updated: Thursday, 28 March 2024"); see `CPR/Part45/Main.lean`
for URLs and the rule-status table of the whole Part. This file type-checks
on its own. As at 14 December 2026 the sources (both sites and the PD 45
page) show no difference of substance in Sections II–III or Tables 2–9.

| Rule / table | Status here |
|---|---|
| r 45.16 | formalised: when Section II applies, the £25 floor, court fees in addition |
| r 45.17, Table 2 | formalised: commencement costs by value band and method of service |
| r 45.18 | formalised: payment within 14 days ends liability for further costs |
| r 45.19, Table 3 | formalised: judgment costs by kind of judgment and amount |
| r 45.20, Table 4 | formalised |
| r 45.21, Table 5 | formalised |
| r 45.22, Table 6 | formalised |
| r 45.23, Table 7 | formalised: every row, including the "one-half of the amount recovered" row and the per-half-hour row |
| r 45.24 | formalised: scope of Section III |
| r 45.25, Table 8 | formalised |
| r 45.26, Table 9 | formalised |

**Money is in pence.** Several Table 3–7 cells are in pounds and pence
(e.g. £57.25), so `pence p q` is £`p`.`q`.

## Points in the official text

* [QA r45-24-3-a] r 45.24(3)(a) defines "‘His Majesty’s Revenue and Customs
  charges’" as "the fixed costs set out in Table 8 and Table 9". Rules
  45.24(2), 45.24(4) and 45.26 use "HMRC charges", which is not defined, and
  the defined term is used nowhere else in Section III. The model reads
  "HMRC charges" as the defined term (`sectionIIIApplies`, `table8`,
  `table9`).
-/

namespace CPR
namespace Part45
namespace Commencement

open Date Part02

/-- `pounds n` is £`n` in pence. -/
def pounds (n : Nat) : Nat := n * 100

/-- `pence p q` is £`p`.`q` (q < 100) in pence. -/
def pence (p q : Nat) : Nat := p * 100 + q

/-! ## r 45.16: scope of Section II -/

/-- r 45.16(2)(a)(i)–(vi): how judgment was obtained on a specified sum. -/
inductive MoneyRoute
  /-- (i) default judgment under r 12.4(1). -/
  | defaultJudgment
  /-- (ii) judgment on admission under r 14.2(5). -/
  | admission
  /-- (iv) summary judgment under Part 24. -/
  | summaryJudgment
  /-- (v) a defence struck out under r 3.4(2)(a) as disclosing no reasonable
  grounds for defending. -/
  | strikeOut
  /-- (vi) r 45.19 applies. -/
  | r45_19
  deriving DecidableEq, Repr

/-- r 45.16(2): the kinds of case to which Section II applies.
(r 45.16(2)(a)(iii) was omitted from 1 October 2023 by S.I. 2023/788
r 23(2)(b), which also substituted "14.2(5)" in (ii).) -/
inductive Case
  /-- (a) the only claim is for a specified sum of value `value` (pence). -/
  | specifiedSum (value : Nat) (route : MoneyRoute)
  /-- (b) the only claim is a fixed-date claim and judgment is given for
  delivery of goods of value `value`. -/
  | goodsFixedDate (value : Nat)
  /-- (c) recovery of land (including possession, including Renting Homes
  claims) and the defendant gives up possession and pays the sum claimed
  and the fixed commencement costs stated. -/
  | landDefendantPaysUp
  /-- (d) recovery of land on (among others) a rent-arrears ground, fixed
  date given, possession ordered, and the defendant either has not
  defended or denied liability or has defended only with payment proposals. -/
  | landRentArrears (onlyPaymentProposalsOrNoDefence : Bool)
  /-- (e) accelerated possession (Part 55 Section II or V) with no defence,
  counterclaim or denial of liability. -/
  | acceleratedPossession (undefended : Bool)
  /-- (f) a successful demotion claim or prohibited conduct standard
  contract order claim. -/
  | demotion (successful : Bool)
  /-- (g) a judgment creditor has taken enforcement steps under Parts 70–73. -/
  | enforcement
  /-- (h) costs ordered under r 27.14(2)(a). -/
  | smallClaimsFixedCosts
  deriving DecidableEq, Repr

/-- r 45.16(2): whether Section II applies. -/
def Case.inSectionII : Case → Bool
  | .specifiedSum v _ => decide (pounds 25 < v)
  | .goodsFixedDate v => decide (pounds 25 < v)
  | .landDefendantPaysUp => true
  | .landRentArrears ok => ok
  | .acceleratedPossession ok => ok
  | .demotion ok => ok
  | .enforcement => true
  | .smallClaimsFixedCosts => true

/-- r 45.16(3): no legal representatives' charges at all where the only
claim is for money or goods not exceeding £25. -/
def noChargesAllowed (onlyMoneyOrGoods : Bool) (value : Nat) : Bool :=
  onlyMoneyOrGoods && decide (value ≤ pounds 25)

/-- r 45.16(1), (4): the costs allowed are the Section II figure plus any
court fee, unless the court orders otherwise. -/
def sectionIICosts (fixed courtFee : Nat) : Nat := fixed + courtFee

/-! ## r 45.17 and Table 2: fixed commencement costs, money or goods -/

/-- Table 2's value bands. A claim for delivery of goods with no value
specified or stated falls in the third band. -/
inductive Table2Band
  | upTo500
  | upTo1000
  | upTo5000OrGoodsNoValue
  | over5000
  deriving DecidableEq, Repr

/-- r 45.17(1)(b): the band, from the amount claimed or the value of goods
(pence; an input of `none` means only delivery of goods, with no value
stated). Values of £25 or less are outside Section II (the result is
`none`). -/
def table2Band : Option Nat → Option Table2Band
  | none => some .upTo5000OrGoodsNoValue
  | some v =>
    if v ≤ pounds 25 then none
    else if v ≤ pounds 500 then some .upTo500
    else if v ≤ pounds 1000 then some .upTo1000
    else if v ≤ pounds 5000 then some .upTo5000OrGoodsNoValue
    else some .over5000

/-- **Table 2** columns 1–2: service by the court or any method other than
personal service by the claimant; personal service by the claimant on a
single defendant.

| band | not personal | personal |
|---|---|---|
| £25 < v ≤ £500 | £50 | £60 |
| £500 < v ≤ £1,000 | £70 | £80 |
| £1,000 < v ≤ £5,000, or goods with no value | £80 | £90 |
| v > £5,000 | £100 | £110 |
-/
def table2Base (b : Table2Band) (personal : Bool) : Nat :=
  match b, personal with
  | .upTo500, false => pounds 50
  | .upTo500, true => pounds 60
  | .upTo1000, false => pounds 70
  | .upTo1000, true => pounds 80
  | .upTo5000OrGoodsNoValue, false => pounds 80
  | .upTo5000OrGoodsNoValue, true => pounds 90
  | .over5000, false => pounds 100
  | .over5000, true => pounds 110

/-- **Table 2** column 3: £15 for each additional defendant personally served
at a separate address by the claimant (every band). -/
def table2PerAdditionalDefendant : Nat := pounds 15

/-- r 45.17: fixed commencement costs (pence). `extraPersonallyServed` is
the number of additional defendants personally served at separate
addresses. Table 6 sums (r 45.17(2)) are added separately. -/
def commencementCosts (value : Option Nat) (personal : Bool) (extraPersonallyServed : Nat) : Nat :=
  match table2Band value with
  | none => 0
  | some b => table2Base b personal + extraPersonallyServed * table2PerAdditionalDefendant

/-- Table 2 boundaries: £500 gives £50, £500.01 gives £70, £1,000 gives £70,
£1,000.01 gives £80, £5,000 gives £80, £5,000.01 gives £100, and £25 gives
nothing. -/
example : commencementCosts (some (pounds 500)) false 0 = pounds 50 := by decide
example : commencementCosts (some (pounds 500 + 1)) false 0 = pounds 70 := by decide
example : commencementCosts (some (pounds 1000)) false 0 = pounds 70 := by decide
example : commencementCosts (some (pounds 1000 + 1)) false 0 = pounds 80 := by decide
example : commencementCosts (some (pounds 5000)) false 0 = pounds 80 := by decide
example : commencementCosts (some (pounds 5000 + 1)) false 0 = pounds 100 := by decide
example : commencementCosts (some (pounds 25)) false 0 = 0 := by decide
example : commencementCosts none true 0 = pounds 90 := by decide
/-- An £8,000 claim in which the claimant personally serves three defendants
at separate addresses: £110 + 2 × £15 = £140. -/
example : commencementCosts (some (pounds 8000)) true 2 = pounds 140 := by decide

/-- Table 2: personal service by the claimant always adds exactly £10. -/
theorem table2_personal_adds_10 (b : Table2Band) :
    table2Base b true = table2Base b false + pounds 10 := by
  cases b <;> decide

/-- Table 2 is monotone in the value of the claim. -/
theorem commencementCosts_mono (v v' : Nat) (p : Bool) (n : Nat) (h : v ≤ v') :
    commencementCosts (some v) p n ≤ commencementCosts (some v') p n := by
  unfold commencementCosts table2Band
  by_cases a1 : v ≤ pounds 25 <;> by_cases a2 : v ≤ pounds 500 <;>
    by_cases a3 : v ≤ pounds 1000 <;> by_cases a4 : v ≤ pounds 5000 <;>
    by_cases b1 : v' ≤ pounds 25 <;> by_cases b2 : v' ≤ pounds 500 <;>
    by_cases b3 : v' ≤ pounds 1000 <;> by_cases b4 : v' ≤ pounds 5000 <;>
    simp only [a1, a2, a3, a4, b1, b2, b3, b4, ↓reduceIte] <;> cases p <;>
    simp only [table2Base, table2PerAdditionalDefendant, pounds] at * <;> omega

/-! ## r 45.18: early payment -/

/-- r 45.18: where the only claim is for a specified sum and the defendant
pays it, with the stated fixed commencement costs, within 14 days after
service of the particulars of claim, the defendant is liable for no further
costs unless the court orders otherwise. -/
abbrev noFurtherCosts (cal : Calendar) (onlySpecifiedSum : Bool)
    (particularsServed paid : Date) : Prop :=
  onlySpecifiedSum = true ∧ withinDaysAfter cal 14 particularsServed paid

/-! ## r 45.19 and Table 3: entry of judgment, money or goods -/

/-- The Table 3 rows. -/
inductive JudgmentKind
  /-- Default of acknowledgment of service, r 12.4(1). -/
  | defaultOfAcknowledgment
  /-- Default of defence, r 12.4(1). -/
  | defaultOfDefence
  /-- Admission, r 14.2(5), claimant accepts the defendant's payment proposal. -/
  | admissionProposalAccepted
  /-- Admission, r 14.2(5), the court decides the date or time of payment. -/
  | admissionCourtDecides
  /-- Summary judgment, or a defence struck out under r 3.4(2)(a), on application. -/
  | summaryJudgmentOrStrikeOut
  /-- Delivery of goods under a regulated agreement (Consumer Credit Act
  1974), no other row applying. -/
  | consumerCreditGoods
  deriving DecidableEq, Repr

/-- **Table 3** (pence), by kind of judgment and whether the amount of the
judgment exceeds £5,000 (the left column is "exceeds £25 but does not
exceed £5,000").

| | ≤ £5,000 | > £5,000 |
|---|---|---|
| default of acknowledgment | £22.00 | £30.00 |
| default of defence | £25.00 | £35.00 |
| admission, proposal accepted | £40.00 | £55.00 |
| admission, court decides payment | £55.00 | £70.00 |
| summary judgment / strike-out | £175.00 | £210.00 |
| consumer credit goods | £60.00 | £85.00 |
-/
def table3 (k : JudgmentKind) (judgment : Nat) : Nat :=
  let high := decide (pounds 5000 < judgment)
  match k, high with
  | .defaultOfAcknowledgment, false => pounds 22
  | .defaultOfAcknowledgment, true => pounds 30
  | .defaultOfDefence, false => pounds 25
  | .defaultOfDefence, true => pounds 35
  | .admissionProposalAccepted, false => pounds 40
  | .admissionProposalAccepted, true => pounds 55
  | .admissionCourtDecides, false => pounds 55
  | .admissionCourtDecides, true => pounds 70
  | .summaryJudgmentOrStrikeOut, false => pounds 175
  | .summaryJudgmentOrStrikeOut, true => pounds 210
  | .consumerCreditGoods, false => pounds 60
  | .consumerCreditGoods, true => pounds 85

/-- r 45.19: the sum in the judgment for legal representatives' charges:
the fixed commencement costs plus the Table 3 amount. -/
def judgmentCosts (commencement : Nat) (k : JudgmentKind) (judgment : Nat) : Nat :=
  commencement + table3 k judgment

/-- r 45.19: default judgment for £3,000 (claim form served by the court):
£80 commencement + £25 = £105. -/
example : judgmentCosts (commencementCosts (some (pounds 3000)) false 0) .defaultOfDefence
    (pounds 3000) = pounds 105 := by decide

/-- Table 3: a judgment over £5,000 always attracts more than one at or
below it, for every kind of judgment. -/
theorem table3_high_gt_low (k : JudgmentKind) (lo hi : Nat) (hlo : lo ≤ pounds 5000)
    (hhi : pounds 5000 < hi) : table3 k lo < table3 k hi := by
  have h1 : decide (pounds 5000 < lo) = false := by simp only [decide_eq_false_iff_not]; omega
  have h2 : decide (pounds 5000 < hi) = true := by simp only [decide_eq_true_eq]; omega
  cases k <;> simp only [table3, h1, h2] <;> decide

/-- Table 3: summary judgment / strike-out is the most expensive row. -/
theorem table3_summary_max (k : JudgmentKind) (j : Nat) :
    table3 k j ≤ table3 .summaryJudgmentOrStrikeOut j := by
  cases k <;> simp only [table3] <;> cases decide (pounds 5000 < j) <;> decide

/-- Table 3 boundary: a £5,000 default judgment gets £25; £5,000.01 gets £35. -/
example : table3 .defaultOfDefence (pounds 5000) = pounds 25 := by decide
example : table3 .defaultOfDefence (pounds 5000 + 1) = pounds 35 := by decide

/-! ## r 45.20 and Table 4: commencement costs, land, demotion, prohibited conduct -/

/-- **Table 4** (r 45.20, for r 45.16(2)(c), (d), (f)): £69.50 (service by the
court or other than personally by the claimant), £77.00 (personal service,
one defendant), plus £15.00 per additional defendant personally served at a
separate address. Table 6 sums are added separately (r 45.20(2)). -/
def table4 (personal : Bool) (extraPersonallyServed : Nat) : Nat :=
  (if personal then pence 77 0 else pence 69 50) + extraPersonallyServed * pounds 15

example : table4 false 0 = pence 69 50 := by decide
example : table4 true 1 = pounds 92 := by decide

/-! ## r 45.21 and Table 5: judgment costs, land -/

/-- **Table 5(1)**: judgment in a r 45.16(2)(d) or (f) case where the claimant
claimed Table 4 commencement costs: those costs plus £57.25. -/
def table5Judgment (commencement : Nat) : Nat := commencement + pence 57 25

/-- **Table 5(2)**: preparing and filing the claim form, accompanying
documents and request for possession where a possession order is made in
an accelerated possession claim (r 45.16(2)(e)): £79.50. -/
def table5Accelerated : Nat := pence 79 50

/-- A rent-arrears possession order after court service: £69.50 + £57.25 = £126.75. -/
example : table5Judgment (table4 false 0) = pence 126 75 := by decide

/-! ## r 45.22 and Table 6: miscellaneous fixed costs -/

/-- The Table 6 rows. -/
inductive Table6Item
  /-- Personal service by a party of a document other than the claim form,
  including the certificate of service, per individual served: £15.00. -/
  | personalServiceOfOtherDocument
  /-- Alternative service permitted under r 6.15, per individual served: £53.25. -/
  | alternativeService
  /-- Service out of the jurisdiction in Scotland, Northern Ireland, the Isle
  of Man or the Channel Islands: £68.25. -/
  | outOfJurisdictionBritishIslands
  /-- Service out of the jurisdiction in any other place: £77.00. -/
  | outOfJurisdictionElsewhere
  deriving DecidableEq, Repr

/-- **Table 6** (pence). -/
def table6 : Table6Item → Nat
  | .personalServiceOfOtherDocument => pence 15 0
  | .alternativeService => pence 53 25
  | .outOfJurisdictionBritishIslands => pence 68 25
  | .outOfJurisdictionElsewhere => pence 77 0

/-! ## r 45.23 and Table 7: enforcement -/

/-- **Table 7**, application under r 70.5(4) to enforce an award as if
payable under a court order, by the amount outstanding (pence):
£25 < x ≤ £250: £30.75; ≤ £600: £41.00; ≤ £2,000: £69.50; > £2,000: £75.50.
`none` for £25 or less (no row). -/
def table7Award (outstanding : Nat) : Option Nat :=
  if outstanding ≤ pounds 25 then none
  else if outstanding ≤ pounds 250 then some (pence 30 75)
  else if outstanding ≤ pounds 600 then some (pence 41 0)
  else if outstanding ≤ pounds 2000 then some (pence 69 50)
  else some (pence 75 50)

/-- **Table 7**, questioning a judgment debtor under r 71.2 before a court
officer: £15.00 for each half hour **or part**. -/
def table7Questioning (minutes : Nat) : Nat := ((minutes + 29) / 30) * pounds 15

/-- **Table 7**, a final third party debt order (r 72.8(6)(a)) or an order
for payment out of money in court (r 72.10(1)(b)): one-half of the amount
recovered if it is less than £150, otherwise £98.50.

Modelling choice: half of an odd number of pence is rounded down. -/
def table7ThirdPartyDebt (recovered : Nat) : Nat :=
  if recovered < pounds 150 then recovered / 2 else pence 98 50

/-- **Table 7**, a final charging order (r 73.10(6A)(a), 73.10(7)(a) or
73.10A(3)(a)): £110.00, plus reasonable disbursements for search fees and
registration. -/
def table7ChargingOrder (searchAndRegistration : Nat) : Nat := pounds 110 + searchAndRegistration

/-- **Table 7**, registration of a certificate under Schedule 6 to the Civil
Jurisdiction and Judgments Act 1982: £39.00. -/
def table7CJJARegistration : Nat := pounds 39

/-- **Table 7**, permission under r 83.13 to enforce a judgment for possession
of land: £42.50 basic, plus £2.75 for each additional person to whom notice
is to be given. -/
def table7PossessionPermission (additionalPersons : Nat) : Nat :=
  pence 42 50 + additionalPersons * pence 2 75

/-- Remaining Table 7 rows (pence). -/
inductive Table7Fixed
  /-- Issue of a writ of control (r 83.1(2)(k)): £51.75. -/
  | writOfControl
  /-- Issue of a writ of execution (r 83.1(2)(l)): £51.75. -/
  | writOfExecution
  /-- Request for a warrant of control under r 83.15 for a sum over £25: £2.25. -/
  | warrantOfControl
  /-- Request for a warrant of delivery under r 83.15 for a sum over £25: £2.25. -/
  | warrantOfDelivery
  /-- Attachment of earnings, costs allowed under r 89.10 or CCR Order 28
  r 10, per attendance at the hearing: £8.50. -/
  | attachmentOfEarningsAttendance
  deriving DecidableEq, Repr

/-- The fixed Table 7 rows. -/
def table7Fixed : Table7Fixed → Nat
  | .writOfControl => pence 51 75
  | .writOfExecution => pence 51 75
  | .warrantOfControl => pence 2 25
  | .warrantOfDelivery => pence 2 25
  | .attachmentOfEarningsAttendance => pence 8 50

/-- r 71.2 questioning: 30 minutes is one unit (£15), 31 minutes two (£30). -/
example : table7Questioning 30 = pounds 15 := by decide
example : table7Questioning 31 = pounds 30 := by decide
/-- Third party debt: £149.99 recovered gives £74.99 (half, rounded down);
£150 gives £98.50. -/
example : table7ThirdPartyDebt (pounds 150 - 1) = pence 74 99 := by decide
example : table7ThirdPartyDebt (pounds 150) = pence 98 50 := by decide
/-- Award enforcement boundaries. -/
example : table7Award (pounds 250) = some (pence 30 75) := by decide
example : table7Award (pounds 250 + 1) = some (pence 41 0) := by decide
example : table7Award (pounds 2000 + 1) = some (pence 75 50) := by decide

/-- Table 7: the third party debt figure is monotone in the amount recovered
(the switch at £150 is upwards: half of under £150 is under £75 < £98.50),
and never exceeds £98.50. -/
theorem table7ThirdPartyDebt_mono (r r' : Nat) (h : r ≤ r') :
    table7ThirdPartyDebt r ≤ table7ThirdPartyDebt r' := by
  simp only [table7ThirdPartyDebt]; (repeat' split) <;> simp only [pounds, pence] at * <;> omega

theorem table7ThirdPartyDebt_le (r : Nat) : table7ThirdPartyDebt r ≤ pence 98 50 := by
  simp only [table7ThirdPartyDebt]; split <;> simp only [pounds, pence] at * <;> omega

/-- r 71.2 questioning costs are monotone in the time taken. -/
theorem table7Questioning_mono (m m' : Nat) (h : m ≤ m') :
    table7Questioning m ≤ table7Questioning m' := by
  simp only [table7Questioning, pounds]; omega

/-! ## Section III: HMRC (rr 45.24–45.26, Tables 8–9) -/

/-- r 45.24(1): Section III applies where the only claim is one conducted by
an HMRC Officer in the County Court for recovery of a debt and the
Commissioners obtain judgment. (2): only these costs are allowed unless
the court orders otherwise; (4) they are claimed as legal representative's
costs; (5) court fees are allowed in addition.

[QA r45-24-3-a] Paragraphs (2) and (4) and r 45.26 say "HMRC charges"; the
term defined in paragraph (3)(a) is "His Majesty’s Revenue and Customs
charges" (the fixed costs in Tables 8 and 9). The model treats the two as
the same. -/
abbrev sectionIIIApplies (hmrcOfficerCountyCourtDebtOnly judgmentObtained : Bool) : Prop :=
  hmrcOfficerCountyCourtDebtOnly = true ∧ judgmentObtained = true

/-- **Table 8** (r 45.25): HMRC fixed commencement costs by the amount claimed:
≤ £1,000: nil; £1,000 < v ≤ £15,000: £60; ≤ £100,000: £100; above: £180. -/
def table8 (v : Nat) : Nat :=
  if v ≤ pounds 1000 then 0
  else if v ≤ pounds 15000 then pounds 60
  else if v ≤ pounds 100000 then pounds 100
  else pounds 180

/-- **Table 9** (r 45.26): HMRC judgment costs: ≤ £5,000: £15; above: £20. -/
def table9 (v : Nat) : Nat := if v ≤ pounds 5000 then pounds 15 else pounds 20

/-- r 45.26: HMRC charges included in the judgment: Table 8 + Table 9. -/
def hmrcJudgmentCharges (v : Nat) : Nat := table8 v + table9 v

/-- Table 8/9 boundaries: £1,000 gives nil commencement costs + £15, and
£1,000.01 gives £60 + £15. -/
example : hmrcJudgmentCharges (pounds 1000) = pounds 15 := by decide
example : hmrcJudgmentCharges (pounds 1000 + 1) = pounds 75 := by decide
example : hmrcJudgmentCharges (pounds 15000 + 1) = pounds 120 := by decide
example : hmrcJudgmentCharges (pounds 100000 + 1) = pounds 200 := by decide

/-- Tables 8 and 9 are monotone in value. -/
theorem hmrcJudgmentCharges_mono (v v' : Nat) (h : v ≤ v') :
    hmrcJudgmentCharges v ≤ hmrcJudgmentCharges v' := by
  simp only [hmrcJudgmentCharges, table8, table9]; (repeat' split) <;>
    simp only [pounds] at * <;> omega

/-- HMRC charges never exceed £200. -/
theorem hmrcJudgmentCharges_le (v : Nat) : hmrcJudgmentCharges v ≤ pounds 200 := by
  simp only [hmrcJudgmentCharges, table8, table9]; (repeat' split) <;>
    simp only [pounds] at * <;> omega

end Commencement
end Part45
end CPR
