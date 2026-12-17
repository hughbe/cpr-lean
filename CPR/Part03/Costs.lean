import CPR.Part02.Time

/-!
# CPR Part 3, Sections II and III: costs management and costs capping

Source: <https://www.legislation.gov.uk/uksi/1998/3132/part/3>
(the definitive text, up to date to 14 Dec 2026), compared with
<https://www.justice.gov.uk/courts/procedure-rules/civil/rules/part03>
(page "Updated: Tuesday, 5 September 2023"). Section I (rr 3.1–3.11) and the
rule-status table for the whole Part are in `CPR/Part03/Main.lean`; this
file type-checks on its own and does not import it.

| Rule | Status here |
|---|---|
| r 3.12 | formalised: when Section II applies (£10m, 22 April 2014, 6 April 2016, children, fixed/scale costs, court orders) |
| r 3.13 | formalised: who files budgets, when (DQ or 21 days before first CMC), budget discussion reports (7 days), form |
| r 3.14 | formalised: non-filer treated as filing a budget of court fees only |
| r 3.15 | formalised: when a CMO must be made; r 3.15(5) caps (higher of £1,000 / 1%; 2%); rest structural |
| r 3.15A | partial: particulars of variation and outcomes |
| r 3.16 | formalised: definition of a costs management conference; (2) omitted by S.I. 2026/817 (1 Oct 2026) |
| r 3.17 | formalised: r 3.17(3) incurred costs not approved; rest structural |
| r 3.18 | formalised: no departure from budget without good reason; totals across phases; (c) comments under r 3.15(4) or r 3.17(3) taken into account |
| r 3.19 | formalised: definitions, conditions, factors, variation, effect of a cap |
| r 3.20 | formalised: contents of the application notice |
| r 3.21 | structural |

Money is in **pounds** (`Nat`) for the r 3.12 and r 3.13 thresholds, which
are stated in whole pounds, and in **pence** for the r 3.15(5) caps, which
involve percentages.
-/

namespace CPR
namespace Part03

open Date Part02

/-! ## r 3.12: when costs management applies -/

namespace CostsManagement

/-- The value of the claim as it appears on the claim form. -/
inductive ClaimValue
  /-- r 3.12(1)(a): "the amount of money claimed as stated on the claim
  form", in pounds. -/
  | quantified (pounds : Nat)
  /-- r 3.12(1)(b): a monetary claim not (fully) quantified, or a
  non-monetary claim, with the value (if any) stated on the claim form. -/
  | unquantified (statedValue : Option Nat)
  deriving DecidableEq, Repr

/-- £10 million, the r 3.12(1)(a)–(b) threshold, in pounds. -/
def tenMillion : Nat := 10000000

/-- 22 April 2014: r 3.12(1)(a)–(b) apply to claims commenced on or after
this date. -/
def valueExceptionStart : Date := Date.ofYMD 2014 4 22
/-- 6 April 2016: r 3.12(1)(c) applies to proceedings commenced on or after
this date. -/
def childExceptionStart : Date := Date.ofYMD 2016 4 6

/-- The facts relevant to r 3.12. -/
structure Claim where
  part7 : Bool
  multiTrack : Bool
  commenced : Date
  value : ClaimValue
  /-- r 3.12(1)(c): made by or on behalf of a child. -/
  childClaim : Bool
  /-- r 3.12(1)(c): on the child reaching majority the court has ordered
  that the exception no longer applies. -/
  childExceptionLifted : Bool
  /-- r 3.12(1)(d): the proceedings are subject to fixed or scale costs.

  [QA r3-12-1-d] The official text reads "where the proceeding are the
  subject of fixed costs or scale costs"; "proceeding" should be plural. The
  slip is in S.I. 2016/234 as made and has no effect on the condition. -/
  fixedOrScaleCosts : Bool
  /-- r 3.12(1)(e): the court otherwise orders. -/
  courtOrderedDisapplication : Bool
  /-- r 3.12(1A): the court orders that Section II applies. -/
  courtOrderedApplication : Bool

namespace Claim

def quantifiedAtLeast (v : ClaimValue) (n : Nat) : Bool :=
  match v with
  | .quantified p => decide (n ≤ p)
  | .unquantified _ => false

def statedAtLeast (v : ClaimValue) (n : Nat) : Bool :=
  match v with
  | .quantified _ => false
  | .unquantified (some p) => decide (n ≤ p)
  | .unquantified none => false

/-- r 3.12(1)(a)–(e): the exceptions. -/
abbrev excepted (c : Claim) : Prop :=
  (valueExceptionStart.num ≤ c.commenced.num ∧
      (quantifiedAtLeast c.value tenMillion = true ∨ statedAtLeast c.value tenMillion = true))
  ∨ (childExceptionStart.num ≤ c.commenced.num ∧ c.childClaim = true ∧
      c.childExceptionLifted = false)
  ∨ c.fixedOrScaleCosts = true
  ∨ c.courtOrderedDisapplication = true

/-- r 3.12(1)–(1A): whether Section II (and PD 3D) applies.

Modelling choices:
* an order under r 3.12(1A) ("any other proceedings") is taken to be able
  to bring in any proceedings, including an excepted Part 7 multi-track
  claim;
* claims commenced before 22 April 2014 are not within the value exceptions
  of r 3.12(1)(a)–(b) as now worded; earlier transitional provision is not
  modelled;
* an unquantified claim with no statement of value is not within (b). -/
abbrev sectionApplies (c : Claim) : Prop :=
  (c.part7 = true ∧ c.multiTrack = true ∧ ¬ c.excepted) ∨ c.courtOrderedApplication = true

/-- A Part 7 multi-track claim for a stated sum under £10 million, not by a
child, not subject to fixed or scale costs and with no contrary order, is
subject to costs management. -/
theorem applies_under_ten_million (c : Claim) (p : Nat)
    (h7 : c.part7 = true) (hm : c.multiTrack = true) (hv : c.value = .quantified p)
    (hp : p < tenMillion) (hc : c.childClaim = false) (hf : c.fixedOrScaleCosts = false)
    (ho : c.courtOrderedDisapplication = false) : c.sectionApplies := by
  refine Or.inl ⟨h7, hm, ?_⟩
  rintro (⟨-, h | h⟩ | ⟨-, h, -⟩ | h | h)
  · simp [hv, quantifiedAtLeast] at h; omega
  · simp [hv, statedAtLeast] at h
  · rw [hc] at h; cases h
  · rw [hf] at h; cases h
  · rw [ho] at h; cases h

/-- A claim for £10 million or more commenced on or after 22 April 2014 is
outside costs management unless the court orders otherwise under r 3.12(1A). -/
theorem not_applies_ten_million (c : Claim) (p : Nat)
    (hd : valueExceptionStart.num ≤ c.commenced.num) (hv : c.value = .quantified p)
    (hp : tenMillion ≤ p) (ho : c.courtOrderedApplication = false) : ¬ c.sectionApplies := by
  rintro (⟨-, -, hx⟩ | h)
  · exact hx (Or.inl ⟨hd, Or.inl (by simp [hv, quantifiedAtLeast, hp])⟩)
  · rw [ho] at h; cases h

/-- Outside the multi-track (or outside Part 7), Section II applies only by
order under r 3.12(1A). -/
theorem not_multitrack_needs_order (c : Claim) (h : c.multiTrack = false)
    (ho : c.courtOrderedApplication = false) : ¬ c.sectionApplies := by
  rintro (⟨-, h', -⟩ | h')
  · rw [h] at h'; cases h'
  · rw [ho] at h'; cases h'

/-- A typical claim: Part 7, multi-track, commenced 1 June 2024. -/
def sample (p : Nat) : Claim :=
  { part7 := true, multiTrack := true, commenced := Date.ofYMD 2024 6 1,
    value := .quantified p, childClaim := false, childExceptionLifted := false,
    fixedOrScaleCosts := false, courtOrderedDisapplication := false,
    courtOrderedApplication := false }

example : (sample 9999999).sectionApplies := by decide
example : ¬ (sample 10000000).sectionApplies := by decide
/-- A child's claim commenced in 2024 is excepted by r 3.12(1)(c). -/
example : ¬ ({ sample 500000 with childClaim := true } : Claim).sectionApplies := by decide
/-- A child's claim commenced before 6 April 2016 is not. -/
example : ({ sample 500000 with childClaim := true, commenced := Date.ofYMD 2016 4 5 } :
    Claim).sectionApplies := by decide
/-- An unquantified claim stated to be worth £12 million is excepted by
r 3.12(1)(b). -/
example : ¬ ({ sample 0 with value := .unquantified (some 12000000) } :
    Claim).sectionApplies := by decide

end Claim

/-! ## r 3.13: filing and exchanging budgets -/

/-- £50,000, the r 3.13(1)(a) threshold, in pounds. -/
def fiftyThousand : Nat := 50000

/-- When budgets must be filed and exchanged under r 3.13(1). -/
inductive BudgetTime
  /-- (a) with the directions questionnaire. -/
  | withDirectionsQuestionnaire
  /-- (b) not later than 21 days before the first case management
  conference. -/
  | before21DaysOfFirstCMC
  deriving DecidableEq, Repr

/-- r 3.13(1): which time applies, given the stated value of the claim on
the claim form (pounds).

Modelling choice: a claim form with no stated value is "any other case". -/
def budgetTime : Option Nat → BudgetTime
  | some v => if v < fiftyThousand then .withDirectionsQuestionnaire else .before21DaysOfFirstCMC
  | none => .before21DaysOfFirstCMC

/-- r 3.13(1): a party must file and exchange a budget unless a litigant in
person or the court otherwise orders. -/
def mustFileBudget (litigantInPerson courtOrderedOtherwise : Bool) : Bool :=
  !litigantInPerson && !courtOrderedOtherwise

/-- r 3.13(2): a party must file an agreed budget discussion report if
another party has filed and exchanged a budget and it is not a litigant in
person. -/
def mustFileBDR (litigantInPerson anotherPartyFiledBudget : Bool) : Bool :=
  !litigantInPerson && anotherPartyFiledBudget

/-- r 3.13(1)(b): a budget filed on day `d` is in time for a first CMC on
day `cmc`.

Modelling choice: "not later than 21 days before" (and "no later than 7 days
before" in r 3.13(2)) are read as "at least 21 (7) days before", i.e. as
clear days under r 2.8(3). -/
abbrev budgetInTime (cal : Calendar) (cmc d : Date) : Prop := atLeastDaysBefore cal 21 cmc d

/-- r 3.13(2): the budget discussion report is in time. -/
abbrev bdrInTime (cal : Calendar) (cmc d : Date) : Prop := atLeastDaysBefore cal 7 cmc d

theorem budgetInTime_iff (cal : Calendar) (cmc d : Date) :
    budgetInTime cal cmc d ↔ d.num + 22 ≤ cmc.num :=
  atLeastDaysBefore_long cal (by decide) _ _

theorem bdrInTime_iff (cal : Calendar) (cmc d : Date) :
    bdrInTime cal cmc d ↔ d.num + 8 ≤ cmc.num :=
  atLeastDaysBefore_long cal (by decide) _ _

/-- Anything filed in time for the budget deadline is also in time for the
budget discussion report deadline, because the BDR deadline is two weeks
later. -/
theorem budget_deadline_before_bdr (cal : Calendar) (cmc d : Date)
    (h : budgetInTime cal cmc d) : bdrInTime cal cmc (d + 14) := by
  rw [budgetInTime_iff] at h
  rw [bdrInTime_iff]
  simp; omega

/-- For a first CMC on Tuesday 3 March 2026, budgets must be filed by Monday
9 February and the budget discussion report by Monday 23 February. -/
example : budgetInTime Calendar.englandWales (Date.ofYMD 2026 3 3) (Date.ofYMD 2026 2 9) := by
  decide
example : ¬ budgetInTime Calendar.englandWales (Date.ofYMD 2026 3 3) (Date.ofYMD 2026 2 10) := by
  decide
example : bdrInTime Calendar.englandWales (Date.ofYMD 2026 3 3) (Date.ofYMD 2026 2 23) := by
  decide
example : ¬ bdrInTime Calendar.englandWales (Date.ofYMD 2026 3 3) (Date.ofYMD 2026 2 24) := by
  decide

example : budgetTime (some 49999) = .withDirectionsQuestionnaire := by decide
example : budgetTime (some 50000) = .before21DaysOfFirstCMC := by decide

/-- r 3.13(3)(b): where all parties consent to an application for an order
to file and exchange budgets, the court shall make it, other than in an
exceptional case. -/
def mustOrderBudgets (allConsent exceptionalCase : Bool) : Bool := allConsent && !exceptionalCase

/-- r 3.13(5): formal requirements of every budget. -/
structure BudgetForm where
  dated : Bool
  verifiedByStatementOfTruth : Bool
  signedBySeniorLegalRepresentative : Bool
  deriving DecidableEq, Repr

abbrev BudgetForm.complete (b : BudgetForm) : Prop :=
  b.dated = true ∧ b.verifiedByStatementOfTruth = true ∧ b.signedBySeniorLegalRepresentative = true

/-! ## r 3.14: failure to file a budget -/

/-- r 3.14: the budget a party is treated as having filed. `filed` is the
total of any budget actually filed; `courtFees` the applicable court fees.
`none` means no budget is attributed (the court otherwise ordered). -/
def treatedBudget (filed : Option Nat) (courtFees : Nat) (courtOrderedOtherwise : Bool) :
    Option Nat :=
  match filed with
  | some b => some b
  | none => if courtOrderedOtherwise then none else some courtFees

/-- A party that fails to file a budget is treated as having filed one
comprising only the applicable court fees. -/
theorem non_filer_court_fees_only (fees : Nat) :
    treatedBudget none fees false = some fees := rfl

/-! ## r 3.15: costs management orders -/

/-- r 3.15(2): where budgets have been filed and exchanged the court will
make a costs management order unless satisfied that the litigation can be
conducted justly and at proportionate cost without one. -/
def mustMakeCMO (budgetsFiledAndExchanged satisfiedWithoutCMO : Bool) : Bool :=
  budgetsFiledAndExchanged && !satisfiedWithoutCMO

/-- £1,000 in pence. -/
def oneThousandPounds : Nat := 100000

/-- r 3.15(5)(a): the cap on recoverable costs of initially completing
Precedent H, in pence: the higher of £1,000 and 1% of the total of incurred
and budgeted costs. -/
def precedentHCap (totalPence : Nat) : Nat := max oneThousandPounds (totalPence / 100)

/-- r 3.15(5)(a) as written: costs `c` do not exceed the higher of £1,000
and 1% of the total. -/
abbrev withinPrecedentHLimit (c totalPence : Nat) : Prop :=
  c ≤ oneThousandPounds ∨ 100 * c ≤ totalPence

/-- r 3.15(5)(b): the cap on all other recoverable costs of budgeting and
costs management, in pence: 2% of the total. -/
def otherBudgetingCap (totalPence : Nat) : Nat := 2 * totalPence / 100

abbrev withinOtherBudgetingLimit (c totalPence : Nat) : Prop := 100 * c ≤ 2 * totalPence

/-- The computed cap is exact: costs are within r 3.15(5)(a) iff they do not
exceed `precedentHCap` (rounding down to the penny loses nothing). -/
theorem precedentHCap_exact (c t : Nat) :
    withinPrecedentHLimit c t ↔ c ≤ precedentHCap t := by
  simp only [withinPrecedentHLimit, precedentHCap, oneThousandPounds]; omega

theorem otherBudgetingCap_exact (c t : Nat) :
    withinOtherBudgetingLimit c t ↔ c ≤ otherBudgetingCap t := by
  simp only [withinOtherBudgetingLimit, otherBudgetingCap]; omega

/-- £1,000 may always be recovered for Precedent H, however small the case. -/
theorem precedentHCap_ge_1000 (t : Nat) : oneThousandPounds ≤ precedentHCap t := by
  simp only [precedentHCap]; omega

/-- Once incurred plus budgeted costs reach £100,000, the 1% limb governs. -/
theorem precedentHCap_one_percent (t : Nat) (h : 10000000 ≤ t) :
    precedentHCap t = t / 100 := by
  simp only [precedentHCap, oneThousandPounds]; omega

/-- In such cases the whole cost of budgeting and costs management,
save in exceptional circumstances, is at most 3% of the total. -/
theorem budgeting_costs_le_three_percent (a b t : Nat) (ht : 10000000 ≤ t)
    (ha : withinPrecedentHLimit a t) (hb : withinOtherBudgetingLimit b t) :
    100 * (a + b) ≤ 3 * t := by
  simp only [withinPrecedentHLimit, withinOtherBudgetingLimit, oneThousandPounds] at *; omega

/-- Where incurred and budgeted costs total £250,000, the Precedent H cap is
£2,500 and the cap on other budgeting costs is £5,000. -/
example : precedentHCap 25000000 = 250000 := by decide
example : otherBudgetingCap 25000000 = 500000 := by decide
/-- Where the total is £50,000, the £1,000 floor applies. -/
example : precedentHCap 5000000 = 100000 := by decide

/-- r 3.15(5) applies "save in exceptional circumstances". -/
abbrev budgetingCostsRecoverable (exceptional : Bool) (precedentH other totalPence : Nat) : Prop :=
  exceptional = true ∨
    (withinPrecedentHLimit precedentH totalPence ∧ withinOtherBudgetingLimit other totalPence)

/-! ## r 3.15A: variation of budgets -/

/-- r 3.15A(3)–(4): what the revising party must do. -/
structure VariationParticulars where
  servedOnEveryOtherParty : Bool                 -- (3)(a)
  confinedToAdditionalCosts : Bool               -- (3)(b)
  certifiedNotPreviouslyIncluded : Bool          -- (3)(c)
  submittedToCourtWithLastBudget : Bool          -- (4)
  agreed : Bool
  /-- (4) an explanation of the points of difference, if not agreed. -/
  explanationOfDifferences : Bool
  deriving DecidableEq, Repr

abbrev VariationParticulars.complete (v : VariationParticulars) : Prop :=
  v.servedOnEveryOtherParty = true ∧ v.confinedToAdditionalCosts = true ∧
    v.certifiedNotPreviouslyIncluded = true ∧ v.submittedToCourtWithLastBudget = true ∧
    (v.agreed = false → v.explanationOfDifferences = true)

/-- r 3.15A(5): what the court may do with the proposed variations. -/
inductive VariationOutcome | approve | vary | disallow | listFurtherHearing
  deriving DecidableEq, Repr

/-! ## r 3.16: costs management conferences

Source check: r 3.16(2) ("Where practicable, costs management conferences
should be conducted by telephone or in writing") was omitted by
S.I. 2026/817 r 5, in force 1 Oct 2026 (legislation.gov.uk). It is not
modelled; only r 3.16(1) remains. -/

inductive HearingPurpose | costsManagement | caseManagement | other
  deriving DecidableEq, Repr

/-- r 3.16(1): a hearing convened solely for the purpose of costs
management is a costs management conference. -/
abbrev isCostsManagementConference (purposes : List HearingPurpose) : Prop :=
  purposes ≠ [] ∧ purposes.all (· == .costsManagement) = true

example : isCostsManagementConference [.costsManagement] := by decide
example : ¬ isCostsManagementConference [.costsManagement, .caseManagement] := by decide

/-! ## r 3.17: incurred costs -/

/-- r 3.17(3): the court may not approve costs incurred up to and including
the date of a costs management hearing, subject to r 3.15A (under
r 3.15A(6) the court may vary the budget for variation costs incurred
before the variation order but after the costs management order). -/
abbrev mayApproveCost (incurredOn hearing : Date) (variationCostAfterCMO : Bool) : Prop :=
  hearing.num < incurredOn.num ∨ variationCostAfterCMO = true

/-- Costs incurred on the very day of the hearing cannot be approved
(except as variation costs). -/
theorem same_day_costs_not_approved (d : Date) : ¬ mayApproveCost d d false := by
  rintro (h | h)
  · omega
  · cases h

/-! ## r 3.18: assessment on the standard basis after a CMO -/

/-- One phase of a budget on assessment. -/
structure PhaseAssessment where
  /-- Last approved or agreed budgeted costs for the phase. -/
  budget : Nat
  /-- The sum allowed on assessment. -/
  allowed : Nat
  /-- The court is satisfied there is good reason to depart. -/
  goodReason : Bool

/-- r 3.18(b): the court does not depart from the approved or agreed
budgeted costs unless satisfied there is good reason.

Modelling choice: "depart" covers both directions. Whether a lower figure
(e.g. because less was spent) is itself a good reason is a matter for the
court and is not modelled; the indemnity principle is outside Part 3. -/
abbrev PhaseAssessment.permissible (p : PhaseAssessment) : Prop :=
  p.allowed = p.budget ∨ p.goodReason = true

/-- Without good reason, a receiving party never recovers more than its last
approved or agreed budget for a phase. -/
theorem PhaseAssessment.le_budget (p : PhaseAssessment) (h : p.permissible)
    (hg : p.goodReason = false) : p.allowed ≤ p.budget := by
  rcases h with h | h
  · omega
  · rw [hg] at h; cases h

def totalAllowed : List PhaseAssessment → Nat
  | [] => 0
  | p :: ps => p.allowed + totalAllowed ps

def totalBudget : List PhaseAssessment → Nat
  | [] => 0
  | p :: ps => p.budget + totalBudget ps

/-- Summed over all phases: where no phase shows good reason to depart, the
costs allowed on the standard basis never exceed the total budget. -/
theorem total_le_budget (ps : List PhaseAssessment)
    (h : ∀ p ∈ ps, p.permissible ∧ p.goodReason = false) :
    totalAllowed ps ≤ totalBudget ps := by
  induction ps with
  | nil => simp [totalAllowed, totalBudget]
  | cons p ps ih =>
    have hp := h p (List.mem_cons_self ..)
    have := PhaseAssessment.le_budget p hp.1 hp.2
    have := ih (fun q hq => h q (List.mem_cons_of_mem _ hq))
    simp only [totalAllowed, totalBudget]; omega

/-- r 3.18(c): where comments on costs come from. Both kinds must be
recorded on the face of the order to engage r 3.18(c).

[QA r3-18-c-justice] legislation.gov.uk reads "take into account any
comments made pursuant to rule 3.15(4) or 3.17(3) and recorded on the face of
the order" (r 3.18(c) inserted by S.I. 2017/95; "3.17(3)" substituted by
S.I. 2020/747 r 4(6)). The justice.gov.uk page reads only "rule 3.17(3)",
dropping r 3.15(4). The reference to r 3.15(4) has been in r 3.18(c) since
it was inserted, so the justice.gov.uk wording was never the law; the rules
themselves are sound. The model follows legislation.gov.uk, and
`ignoring_r3_15_4_comment` shows the difference. -/
inductive RecordedComment
  /-- r 3.15(4): comments about incurred costs recorded on the face of a
  case management order (whether or not a costs management order is made). -/
  | onIncurredCostsR3_15_4
  /-- r 3.17(3)(b): comments on costs incurred up to and including the date
  of the costs management hearing. -/
  | onPreHearingCostsR3_17_3
  deriving DecidableEq, Repr

/-- r 3.18: what the court does when assessing costs on the standard basis
where a costs management order has been made. -/
structure StandardBasisAssessment where
  /-- (a) regard had to the last approved or agreed budgeted costs for each
  phase. -/
  regardToBudget : Bool
  /-- (b) the phase-by-phase outcome. -/
  phases : List PhaseAssessment
  /-- (c) comments recorded on the face of the order under r 3.15(4) or
  r 3.17(3). -/
  recordedComments : List RecordedComment
  /-- (c) the comments actually taken into account. -/
  commentsTakenIntoAccount : List RecordedComment

/-- r 3.18(a)–(c): the assessment complies with r 3.18. -/
abbrev StandardBasisAssessment.complies (a : StandardBasisAssessment) : Prop :=
  a.regardToBudget = true ∧ (∀ p ∈ a.phases, p.permissible) ∧
    ∀ c ∈ a.recordedComments, c ∈ a.commentsTakenIntoAccount

/-- An assessment that ignores a recorded r 3.15(4) comment on incurred
costs does not comply with r 3.18(c). On the justice.gov.uk text, which
cites r 3.17(3) only, such an assessment would comply
[QA r3-18-c-justice]. -/
theorem ignoring_r3_15_4_comment (a : StandardBasisAssessment)
    (hr : RecordedComment.onIncurredCostsR3_15_4 ∈ a.recordedComments)
    (hn : RecordedComment.onIncurredCostsR3_15_4 ∉ a.commentsTakenIntoAccount) :
    ¬ a.complies := by
  rintro ⟨-, -, h⟩; exact hn (h _ hr)

example : ¬ StandardBasisAssessment.complies
    ⟨true, [], [.onIncurredCostsR3_15_4, .onPreHearingCostsR3_17_3], [.onPreHearingCostsR3_17_3]⟩ := by
  decide

/-- Combining rr 3.14 and 3.18: a party that filed no budget, absent a
contrary order and good reason, recovers on each phase no more than the
court fees it is treated as having budgeted. -/
theorem non_filer_recovers_at_most_fees (fees : Nat) (p : PhaseAssessment)
    (hb : treatedBudget none fees false = some p.budget) (h : p.permissible)
    (hg : p.goodReason = false) : p.allowed ≤ fees := by
  have := p.le_budget h hg
  simp [treatedBudget] at hb; omega

end CostsManagement

/-! ## Section III: costs capping (rr 3.19–3.21) -/

namespace CostsCapping

/-- An item of costs. -/
structure CostItem where
  /-- When the work was done. -/
  workDoneOn : Date
  /-- Amount (pence). -/
  amount : Nat
  /-- The item is an additional liability (e.g. success fee). -/
  additionalLiability : Bool

/-- r 3.19(1)(b): "future costs" — work done after the date of the costs
capping order, excluding any additional liability. -/
def CostItem.isFuture (orderDate : Date) (i : CostItem) : Bool :=
  decide (orderDate.num < i.workDoneOn.num) && !i.additionalLiability

def sumIf (p : CostItem → Bool) : List CostItem → Nat
  | [] => 0
  | i :: is => (if p i then i.amount else 0) + sumIf p is

def futureCosts (orderDate : Date) (items : List CostItem) : Nat :=
  sumIf (CostItem.isFuture orderDate) items

def otherCosts (orderDate : Date) (items : List CostItem) : Nat :=
  sumIf (fun i => !CostItem.isFuture orderDate i) items

def totalCosts : List CostItem → Nat
  | [] => 0
  | i :: is => i.amount + totalCosts is

theorem future_add_other (d : Date) (items : List CostItem) :
    futureCosts d items + otherCosts d items = totalCosts items := by
  induction items with
  | nil => rfl
  | cons i is ih =>
    simp only [futureCosts, otherCosts, sumIf, totalCosts] at *
    by_cases hf : CostItem.isFuture d i = true <;> simp [hf] <;> omega

/-- r 3.19(1)(a), (7): the costs recoverable by a party subject to a costs
capping order with cap `cap` (pence) made on `orderDate`: the cap limits only
future costs. -/
def recoverable (orderDate : Date) (cap : Nat) (items : List CostItem) : Nat :=
  otherCosts orderDate items + min (futureCosts orderDate items) cap

/-- A cap never increases what is recoverable. -/
theorem recoverable_le_total (d : Date) (cap : Nat) (items : List CostItem) :
    recoverable d cap items ≤ totalCosts items := by
  have := future_add_other d items
  simp only [recoverable]; omega

/-- A cap does not touch costs of work done before the order (or any
additional liability). -/
theorem past_costs_untouched (d : Date) (cap : Nat) (items : List CostItem) :
    otherCosts d items ≤ recoverable d cap items := by
  simp only [recoverable]; omega

/-- Future costs recovered never exceed the cap. -/
theorem recoverable_le_other_plus_cap (d : Date) (cap : Nat) (items : List CostItem) :
    recoverable d cap items ≤ otherCosts d items + cap := by
  simp only [recoverable]; omega

/-- Order of 1 March 2025 capping future costs at £20,000: £5,000 of earlier
work, £30,000 of later work and a £1,000 success fee (an additional
liability, so not "future costs") yield £5,000 + £20,000 + £1,000 = £26,000. -/
example : recoverable (Date.ofYMD 2025 3 1) 2000000
    [⟨Date.ofYMD 2025 2 1, 500000, false⟩, ⟨Date.ofYMD 2025 6 1, 3000000, false⟩,
     ⟨Date.ofYMD 2025 6 1, 100000, true⟩] = 2600000 := by decide

/-- r 3.19(2): kinds of order outside Section III. -/
inductive OrderKind
  | general
  /-- judicial review costs capping order under Part 4 Criminal Justice and
  Courts Act 2015. -/
  | judicialReviewCCO
  | protectiveCostsOrder
  deriving DecidableEq, Repr

/-- r 3.19(4): the scope of a costs capping order. -/
inductive Scope | wholeLitigation | separatelyTriedIssues
  deriving DecidableEq, Repr

/-- The facts relevant to r 3.19(5). -/
structure CappingConditions where
  kind : OrderKind
  /-- (a) in the interests of justice. -/
  interestsOfJustice : Bool
  /-- (b) substantial risk that without an order costs will be
  disproportionately incurred. -/
  substantialRiskOfDisproportionateCosts : Bool
  /-- (c) the court is satisfied the risk can be adequately controlled by
  (i) case management directions or orders and (ii) detailed assessment. -/
  adequatelyControlledOtherwise : Bool

/-- r 3.19(5): the power to make a costs capping order (at any stage,
against all or any of the parties). -/
abbrev CappingConditions.mayMake (c : CappingConditions) : Prop :=
  c.kind = .general ∧ c.interestsOfJustice = true ∧
    c.substantialRiskOfDisproportionateCosts = true ∧ c.adequatelyControlledOtherwise = false

/-- If case management and detailed assessment can adequately control the
risk, no costs capping order may be made, however disproportionate the costs
are likely to be. -/
theorem no_cap_if_otherwise_controlled (c : CappingConditions)
    (h : c.adequatelyControlledOtherwise = true) : ¬ c.mayMake := by
  rintro ⟨-, -, -, h'⟩; rw [h] at h'; cases h'

/-- r 3.19(6): the circumstances the court will consider. -/
structure CappingFactors where
  /-- (a) substantial imbalance between the parties' financial positions. -/
  financialImbalance : Bool
  /-- (b) whether the costs of fixing the cap are likely to be proportionate. -/
  costOfCapProportionate : Bool
  /-- (c) the stage the proceedings have reached (descriptive). -/
  stage : String
  /-- (d) costs incurred to date (pence). -/
  incurredToDate : Nat
  /-- (d) future costs (pence). -/
  futureCostsEstimate : Nat

/-- r 3.19(7): no variation unless a material and substantial change of
circumstances, or some other compelling reason. -/
abbrev mayVary (materialSubstantialChange compellingReason : Bool) : Prop :=
  materialSubstantialChange = true ∨ compellingReason = true

/-- r 3.20(2): contents of an application for a costs capping order (made on
notice under Part 23, r 3.20(1)). -/
structure ApplicationNotice where
  onNotice : Bool                     -- (1)
  statesScope : Bool                  -- (2)(a)(i)
  statesWhy : Bool                    -- (2)(a)(ii)
  budgetIncurredToDate : Bool         -- (2)(b)(i)
  budgetFuture : Bool                 -- (2)(b)(ii)
  deriving DecidableEq, Repr

abbrev ApplicationNotice.complete (a : ApplicationNotice) : Prop :=
  a.onNotice = true ∧ a.statesScope = true ∧ a.statesWhy = true ∧
    a.budgetIncurredToDate = true ∧ a.budgetFuture = true

/-- r 3.20(3): directions the court may give (structural). -/
inductive Direction
  | scheduleOfCosts | writtenSubmissions | fixHearing | assessor | other
  deriving DecidableEq, Repr

/-- r 3.21: an application to vary is made by Part 23 application notice. -/
def varyByApplicationNotice : Bool := true

end CostsCapping
end Part03
end CPR
