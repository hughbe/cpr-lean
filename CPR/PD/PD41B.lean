import CPR.Part41.Main

/-!
# Practice Direction 41B: Periodical Payments under the Damages Act 1996

Supplements CPR Part 41 (Section II).

Source: <https://www.justice.gov.uk/courts/procedure-rules/civil/rules/part41/pd_part41b>,
page "Updated: Thursday, 6 April 2023", as served on 18 December 2026.
Practice directions are not published on legislation.gov.uk, so the
justice.gov.uk page is the only published text. The rules it refers to are
read from legislation.gov.uk (SI 1998/3132, up to date to 14 Dec 2026).

| Para    | Subject                                                     | Status |
|---------|-------------------------------------------------------------|--------|
| 1       | Factors under r 41.7                                        | formalised (linked to r 41.7) |
| 2.1–2.2 | The award: dependants; step changes under r 41.8(3)          | formalised (linked to r 41.8) |
| 3       | Criteria for an alternative method of funding (r 41.9)      | formalised (linked to r 41.9) |
| 4       | Factors on assignment or charge (r 41.10)                   | formalised (linked to r 41.10) |
| 5       | Variation: the 2005 Order                                   | structural |
| 6       | Settlement: consent orders must meet rr 41.8 and 41.9       | formalised (linked to r 41.8) |
| 7       | Settlement for a child or protected party: r 21.10          | structural |

Counts: 5 formalised, 0 partial, 2 structural, 0 omitted.

## Source check

The rules cited (rr 21.10, 40.6, 41.7–41.10, Part 23), s 2(4) of the
Damages Act 1996, s 1 of the Fatal Accidents Act 1976 and the Damages
(Variation of Periodical Payments) Order 2005 say what the practice
direction says of them, except as follows:

* [QA pd41b-para6] Para 6 applies to "a claim to which rule 36.5 applies".
  Since 6 April 2015 r 36.5 has been "Form and content of a Part 36 offer";
  the rule for Part 36 offers in personal injury claims for future pecuniary
  loss, which was r 36.5 before then, is now r 36.18 (`SettlementOrder`).
* [QA pd41b-page-link] Between the heading and "This practice direction
  supplements CPR Part 41" the page shows a link whose text is
  "pd_part41a", pointing to the PD 41A page.
-/

namespace CPR
namespace PD41B

/-! ## Para 1: factors under r 41.7 -/

/-- Para 1: the factors the court has regard to under r 41.7 (the list is
not exhaustive). -/
structure Factors where
  /-- (1) the scale of the annual payments, after contributory negligence. -/
  scale : Bool
  /-- (2) the claimant's preferred form, with (a) reasons and (b) the
  financial advice received. -/
  claimantPreference : Bool
  claimantReasons : Bool
  financialAdvice : Bool
  /-- (3) the defendant's preferred form and reasons. -/
  defendantPreference : Bool
  deriving DecidableEq, Repr

def Factors.allConsidered (f : Factors) : Bool :=
  f.scale && f.claimantPreference && f.claimantReasons && f.financialAdvice
    && f.defendantPreference

/-- The r 41.7 considerations, with the PD 41B factors filled in from
para 1. -/
def considerations (allCircumstances claimantsNeeds : Bool) (f : Factors) :
    Part41.Considerations :=
  ⟨allCircumstances, claimantsNeeds, f.allConsidered⟩

/-- Overlooking the financial advice the claimant received means r 41.7 is
not complied with. -/
theorem advice_needed (a n : Bool) (f : Factors) (h : f.financialAdvice = false) :
    (considerations a n f).proper = false := by
  simp [considerations, Part41.Considerations.proper, Factors.allConsidered, h]

/-! ## Para 2: the award -/

/-- Para 2.1: an order under r 41.8(2) (payments continuing after the
claimant's death for dependants) may be made where a dependant would have had
a claim under s 1 of the Fatal Accidents Act 1976 had the claimant died at the
time of the accident. -/
abbrev mayOrderForDependants (wouldHaveFAAClaim : Bool) : Prop := wouldHaveFAAClaim = true

/-- Para 2.2: examples of circumstances for a step change under r 41.8(3). -/
inductive StepChange
  | conditionChanges
  | gratuitousCareEnds
  | educationChanges
  | promotion
  | ceasesEarning
  deriving DecidableEq, Repr

/-! ## Para 3: alternative funding (r 41.9) -/

/-- Para 3: the criteria for an alternative method of funding. -/
structure FundingCriteria where
  /-- (1) s 2(4) funding is not possible, or there are good reasons for an
  alternative. -/
  section2_4UnavailableOrGoodReason : Bool
  /-- (2) the method can be maintained for the duration of the award or of
  the method. -/
  maintainable : Bool
  /-- (3) the method will meet the level of payment ordered. -/
  meetsLevel : Bool
  deriving DecidableEq, Repr

def FundingCriteria.met (c : FundingCriteria) : Bool :=
  c.section2_4UnavailableOrGoodReason && c.maintainable && c.meetsLevel

/-- The r 41.9(2) findings, with the PD 41B criteria taken from para 3. -/
def findings (reasonablySecure : Bool) (c : FundingCriteria) : Part41.ContinuityFindings :=
  ⟨reasonablySecure, c.met⟩

/-- r 41.9(2) with para 3: an alternative method may be ordered exactly when
continuity is reasonably secure and all three para 3 criteria are met. -/
theorem alternative_iff (s : Bool) (c : FundingCriteria) (m : String) :
    Part41.mayOrderFunding (findings s c) (.alternative m) ↔ s = true ∧ c.met = true :=
  Iff.rfl

/-- A method that cannot meet the level of payment ordered can never be
ordered, however secure. -/
theorem must_meet_level (c : FundingCriteria) (m : String) (h : c.meetsLevel = false) :
    ¬ Part41.mayOrderFunding (findings true c) (.alternative m) := by
  simp [Part41.mayOrderFunding, findings, FundingCriteria.met, h]

/-! ## Para 4: assignment or charge (r 41.10) -/

/-- Para 4: the factors on an assignment or charge. -/
structure AssignmentFactors where
  /-- (1) value for money of the capitalised value. -/
  valueForMoney : Bool
  /-- (2) the claimant's best interests, and whether they can be met in
  another way. -/
  bestInterests : Bool
  /-- (3) how the claimant will be supported afterwards. -/
  supportAfterwards : Bool
  deriving DecidableEq, Repr

def AssignmentFactors.allConsidered (f : AssignmentFactors) : Bool :=
  f.valueForMoney && f.bestInterests && f.supportAfterwards

/-- r 41.10 with para 4: approval is possible only where special
circumstances make the assignment necessary and every para 4 factor has
been considered. -/
theorem assignment_needs_factors (sc : Bool) (f : AssignmentFactors)
    (h : f.allConsidered = false) : ¬ Part41.mayApproveAssignment sc f.allConsidered := by
  simp [Part41.mayApproveAssignment, h]

/-! ## Para 6: settlement -/

/-- Para 6: a consent order settling a claim for future pecuniary loss in a
personal injury claim, whether made under r 40.6 or on a Part 23
application.

[QA pd41b-para6] Para 6 describes the claim as one "to which rule 36.5
applies"; the model takes it as the claim that r 36.18 now describes. -/
structure SettlementOrder where
  order : Part41.PeriodicalOrder
  funding : Part41.Funding
  findings : Part41.ContinuityFindings
  deriving Repr

/-- Para 6: the consent order must meet r 41.8 (contents) and r 41.9
(funding). -/
abbrev SettlementOrder.valid (s : SettlementOrder) : Prop :=
  s.order.complete = true ∧ Part41.mayOrderFunding s.findings s.funding

/-- A settlement order with s 2(4) funding is valid once its contents meet
r 41.8. -/
theorem section2_4_settlement (o : Part41.PeriodicalOrder) (f : Part41.ContinuityFindings)
    (h : o.complete = true) : SettlementOrder.valid ⟨o, .section2_4, f⟩ :=
  ⟨h, trivial⟩

/-- A settlement order that is not RPI-linked and has no s 2(9) order fails
para 6, even by consent. -/
theorem settlement_needs_indexation (s : SettlementOrder) (h1 : s.order.rpiIndexation = false)
    (h2 : s.order.section2_9Order = false) : ¬ s.valid := by
  rintro ⟨h, -⟩
  rw [Part41.unindexed_needs_s2_9_order s.order h1 h2] at h
  cases h

/-! ## Examples -/

/-- A self-funded scheme by a public body that is secure, maintainable and
meets the payments ordered may be ordered; one that may not last the
claimant's life may not. -/
example : Part41.mayOrderFunding (findings true ⟨true, true, true⟩) (.alternative "scheme") := by
  decide
example : ¬ Part41.mayOrderFunding (findings true ⟨true, false, true⟩) (.alternative "scheme") := by
  decide

end PD41B
end CPR
