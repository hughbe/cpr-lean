import CPR.Part03.Costs
import CPR.Part44.Main

/-!
# Practice Direction 3E: Costs capping

Supplements CPR Part 3, Section III (rr 3.19–3.21).

Source: <https://www.justice.gov.uk/courts/procedure-rules/civil/rules/part03/practice-direction-3f-costs-capping>,
page "Updated: Thursday, 24 November 2022", as served on 18 December 2026.
The URL says "3f"; the page's own heading is "PRACTICE DIRECTION 3E – COSTS
CAPPING", and r 3.20(3)(a)(i) refers to "Practice Direction 3E – Costs
capping", so this file is PD 3E. Practice directions are not published on
legislation.gov.uk, so the justice.gov.uk page is the only published text.
The rules it refers to are read from legislation.gov.uk (SI 1998/3132, up to
date to 14 Dec 2026).

| Para    | Subject                                                     | Status |
|---------|-------------------------------------------------------------|--------|
| 1.1     | Costs capping orders only in exceptional circumstances      | formalised (an added condition on the r 3.19(5) power) |
| 1.2     | Apply as soon as possible; the stage reached is a factor    | structural |
| 2       | The r 3.20 budget in the form of Precedent H                | formalised |
| 3       | The schedule of costs under r 3.20(3)                       | formalised |
| 4.1     | Assessing the amount of the cap                             | partial (the factors are those of r 44.4, structural there; the contingency allowance is a discretion) |
| 5.1     | Meaning of "trust fund"                                     | formalised |
| 5.2–5.3 | Purpose and scope of Section II                             | structural |
| 5.4–5.5 | Notice of intention and budget where costs are sought from a trust fund | formalised |
| 5.6     | Costs capping order of the court's own initiative           | formalised |

Counts: 6 formalised, 1 partial, 2 structural, 0 omitted.

## Source check

The rules cited (rr 3.19–3.21, 44.5) are read from legislation.gov.uk, up to
date to 14 December 2026. r 3.20(3)(a)(i) refers back to "paragraph 3 of
Practice Direction 3E – Costs capping", which matches para 3 here.

* [QA pd03e-para2] Para 2 requires the budget to be "in the form of
  Precedent H annexed to this Practice Direction". The PD 3E page has no
  annex. Precedent H is Annex A to Practice Direction 3D, and the note to
  r 3.15(5) reads "Precedent H is annexed to Practice Direction 3D".
* [QA pd03e-para4-1] Para 4.1 says the court takes into account "the factors
  detailed in rule 44.5". Since 1 April 2013 r 44.5 deals with the amount of
  costs payable under a contract; the factors to be taken into account in
  deciding the amount of costs are in r 44.4 (`CapFactors`).
* [QA pd03e-url] The page's URL names "practice-direction-3f-costs-capping"
  while the page is PD 3E. The PD 3F page (advocate to the court) has a URL
  naming "3g".
-/

namespace CPR
namespace PD03E

open Date Part02 Part03.CostsCapping

/-! ## Para 1.1: exceptional circumstances -/

/-- Para 1.1 with r 3.19(5): the court may make a costs capping order only if
the r 3.19(5) conditions are met and the circumstances are exceptional. -/
abbrev mayMakeOrder (c : CappingConditions) (exceptional : Bool) : Prop :=
  c.mayMake ∧ exceptional = true

/-- Para 1.1 narrows r 3.19(5): every order the practice direction allows
is one the rule allows. -/
theorem pd_within_rule (c : CappingConditions) (e : Bool) (h : mayMakeOrder c e) :
    c.mayMake := h.1

/-- Where the circumstances are not exceptional no order is made, even if
every condition in r 3.19(5) is met. -/
theorem not_exceptional_no_order (c : CappingConditions) : ¬ mayMakeOrder c false := by
  rintro ⟨-, h⟩; cases h

/-! ## Para 1.2: timing -/

/-- Para 1.2: when the application is made, relative to the first case
management hearing. Para 1.2 prefers the first three; the stage reached is a
factor under r 3.19(6)(c) whenever the application is made. -/
inductive ApplicationStage
  | beforeFirstCMC
  | atFirstCMC
  | shortlyAfterFirstCMC
  | later
  deriving DecidableEq, Repr

/-- Para 1.2: the stages the practice direction names as preferred. -/
def ApplicationStage.preferred : ApplicationStage → Bool
  | .later => false
  | _ => true

/-! ## Paras 2 and 3: the budget and the schedule of costs -/

/-- Para 2 with r 3.20(2)(b): the budget that accompanies the application. -/
structure CappingBudget where
  /-- r 3.20(2)(b)(i): costs and disbursements incurred to date. -/
  incurred : Bool
  /-- r 3.20(2)(b)(ii): costs and disbursements likely to be incurred. -/
  future : Bool
  /-- Para 2: in the form of Precedent H. [QA pd03e-para2] Para 2 calls
  Precedent H "annexed to this Practice Direction"; it is annexed to
  Practice Direction 3D. -/
  precedentH : Bool
  deriving DecidableEq, Repr

def CappingBudget.complete (b : CappingBudget) : Bool := b.incurred && b.future && b.precedentH

/-- An application notice complying with r 3.20(1)–(2) and para 2. -/
abbrev applicationComplete (a : ApplicationNotice) (b : CappingBudget) : Prop :=
  a.complete ∧ b.complete = true

/-- A budget not in the form of Precedent H does not comply with para 2. -/
theorem needs_precedent_h (b : CappingBudget) (h : b.precedentH = false) :
    b.complete = false := by
  simp [CappingBudget.complete, h]

/-- Para 3: one row of the schedule of costs a party is directed to file
under r 3.20(3)(a)(i). -/
structure ScheduleRow where
  /-- Column 1: the sub-heading as in the applicant's budget. -/
  subHeading : String
  /-- Column 2: the amount the applicant claims under it (pence). -/
  claimed : Nat
  /-- Column 3: the amount the respondent proposes (pence). -/
  proposed : Nat
  deriving DecidableEq, Repr

/-- Para 3: the schedule of costs. -/
structure Schedule where
  /-- The applicant's budget sub-headings, in order. -/
  budgetHeadings : List String
  rows : List ScheduleRow
  /-- Para 3(b): supported by a statement of truth. -/
  statementOfTruth : Bool
  deriving DecidableEq, Repr

/-- Para 3(a)(i): every budget sub-heading appears in column 1; para 3(b):
a statement of truth.

Modelling choice: para 3(a)(i) requires "each sub-heading as it appears in
the applicant's budget". The model also requires the rows to follow the
budget's order, which para 3 does not state. -/
def Schedule.complete (s : Schedule) : Bool :=
  s.rows.map ScheduleRow.subHeading == s.budgetHeadings && s.statementOfTruth

/-- The total the respondent proposes (pence). -/
def Schedule.proposedTotal (s : Schedule) : Nat := (s.rows.map ScheduleRow.proposed).foldr (· + ·) 0

/-- The total the applicant claims (pence). -/
def Schedule.claimedTotal (s : Schedule) : Nat := (s.rows.map ScheduleRow.claimed).foldr (· + ·) 0

/-- A schedule without a statement of truth never complies with para 3(b). -/
theorem schedule_needs_truth (s : Schedule) (h : s.statementOfTruth = false) :
    s.complete = false := by
  simp [Schedule.complete, h]

/-- A two-heading example: the applicant claims £40,000 and £25,000; the
respondent proposes £30,000 and £20,000. -/
def exSchedule : Schedule :=
  ⟨["Disclosure", "Trial"], [⟨"Disclosure", 4000000, 3000000⟩, ⟨"Trial", 2500000, 2000000⟩], true⟩

example : exSchedule.complete = true := by decide
example : exSchedule.claimedTotal = 6500000 ∧ exSchedule.proposedTotal = 5000000 := by decide
/-- On the reading modelled, rows out of the budget's order do not comply
with para 3(a)(i). -/
example : ({ exSchedule with rows := exSchedule.rows.reverse } : Schedule).complete = false := by
  decide

/-! ## Para 4.1: the amount of the cap -/

/-- Para 4.1: the matters the court takes into account in fixing the amount
of the cap.

[QA pd03e-para4-1] Para 4.1 cites "rule 44.5"; the factors are those of
r 44.4 (`Part44.AmountFactors`). r 44.5 concerns costs payable under a
contract (`Part44.ContractCosts`). Modelling choice: the factors are read as
those of r 44.4. -/
structure CapFactors where
  /-- The r 44.4 factors. -/
  rule44_4 : Part44.AmountFactors
  /-- Para 4.1: a reasonable allowance for contingencies on future costs
  (pence). The allowance is a matter of discretion, so the amount is an
  input. -/
  contingencyAllowance : Nat
  deriving DecidableEq, Repr

/-! ## Section II (paras 5.1–5.6): trust funds -/

/-- Para 5.1: "trust fund" means property which is the subject of a trust, and
includes the estate of a deceased person. -/
inductive FundKind
  | trustProperty
  | deceasedEstate
  | other
  deriving DecidableEq, Repr

def FundKind.isTrustFund : FundKind → Bool
  | .other => false
  | _ => true

/-- The kind of claim (para 5.5). -/
inductive ClaimKind
  | part7
  | part8
  deriving DecidableEq, Repr

/-- Para 5.5: the document the notice and budget accompany. -/
inductive Occasion
  /-- (a) the party's first statement of case. -/
  | firstStatementOfCase
  /-- (b) the party's evidence. -/
  | evidence
  /-- (b) the acknowledgment of service, where a defendant does not intend
  to serve and file evidence. -/
  | acknowledgmentOfService
  | other
  deriving DecidableEq, Repr

/-- Para 5.5: the occasion on which the documents must be filed and served. -/
def requiredOccasion : ClaimKind → Bool → Occasion
  | .part7, _ => .firstStatementOfCase
  | .part8, filesEvidence => if filesEvidence then .evidence else .acknowledgmentOfService

/-- Paras 5.4–5.5: a party to proceedings relating to a trust fund who
intends to seek costs out of the fund. -/
structure TrustCostsParty where
  fund : FundKind
  claim : ClaimKind
  /-- Para 5.4: the party intends to apply for costs out of the fund. -/
  intendsToSeekCostsFromFund : Bool
  /-- Para 5.5(b): for a Part 8 defendant, whether it intends to serve and
  file evidence. -/
  filesEvidence : Bool
  /-- Para 5.4: written notice of the intention filed and served on all
  other parties. -/
  noticeFiledAndServed : Bool
  /-- Para 5.4: a budget of the costs likely to be incurred, with the notice. -/
  budgetWithNotice : Bool
  /-- Para 5.5: the occasion on which the documents were filed and served. -/
  servedWith : Occasion
  deriving DecidableEq, Repr

/-- Para 5.4 applies. -/
def TrustCostsParty.applies (p : TrustCostsParty) : Bool :=
  p.fund.isTrustFund && p.intendsToSeekCostsFromFund

/-- Paras 5.4–5.5 are complied with. -/
def TrustCostsParty.complies (p : TrustCostsParty) : Bool :=
  !p.applies ||
    (p.noticeFiledAndServed && p.budgetWithNotice &&
      p.servedWith == requiredOccasion p.claim p.filesEvidence)

/-- A party to a Part 7 claim who files and serves the notice on any
occasion other than with its first statement of case does not comply with
para 5.5(a). -/
theorem part7_late_notice (p : TrustCostsParty) (h1 : p.applies = true) (h2 : p.claim = .part7)
    (h3 : p.servedWith ≠ .firstStatementOfCase) : p.complies = false := by
  simp [TrustCostsParty.complies, h1, h2, requiredOccasion, h3]

/-- A Part 8 defendant who files no evidence serves the documents with the
acknowledgment of service. -/
example : requiredOccasion .part8 false = .acknowledgmentOfService := rfl

/-- An executor who defends a Part 8 claim about an estate and files the
notice and budget with their evidence complies with paras 5.4–5.5. -/
example : TrustCostsParty.complies ⟨.deceasedEstate, .part8, true, true, true, true, .evidence⟩ =
    true := by decide

/-- Para 5.6: when proceedings relating to a trust fund first come before the
court for directions, the court may make a costs capping order of its own
initiative, whether or not any party has applied. The r 3.19(5) conditions
and para 1.1 still apply. -/
abbrev mayCapOwnInitiative (fund : FundKind) (firstDirections : Bool) (c : CappingConditions)
    (exceptional : Bool) : Prop :=
  fund.isTrustFund = true ∧ firstDirections = true ∧ mayMakeOrder c exceptional

/-- The own-initiative power never extends beyond the general power. -/
theorem own_initiative_within (f : FundKind) (d : Bool) (c : CappingConditions) (e : Bool)
    (h : mayCapOwnInitiative f d c e) : c.mayMake := h.2.2.1

/-! ## Website -/

/-- [QA pd03e-url] The number the URL gives the practice direction, and the
number in its heading. -/
def urlNumber : String := "3F"
def headingNumber : String := "3E"

example : urlNumber ≠ headingNumber := by decide

end PD03E
end CPR
