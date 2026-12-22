import CPR.Part02.Time

/-!
# CPR Part 47, Section IV (continued): provisional assessment (r 47.15)

Source: <https://www.legislation.gov.uk/uksi/1998/3132/part/47>
(the definitive text, up to date to 11 Dec 2026), compared with
<https://www.justice.gov.uk/courts/procedure-rules/civil/rules/part-47-procedure-for-detailed-assessment>
(page "Updated: Wednesday, 6 April 2022"); Practice Direction 47 para 14.1
(same date) for the £75,000 figure, which r 47.15(1) incorporates by
reference.

This file covers r 47.15 and type-checks on its own. The rule-status table
for the whole Part is in `Main.lean`.

| Rule | Subject | Status |
|---|---|---|
| r 47.15 | Provisional assessment: scope (≤ £75,000, High Court or County Court, commenced on or after 1 April 2013); £1,500 cap on costs; 21-day request for an oral hearing; request contents; 14 days' notice; 20% costs rule; listing for a hearing | formalised ((2)–(4) structural: the procedure is in PD 47 para 14) |

Money is in pence.

Source check (14 December 2026): r 47.15 on
<https://www.legislation.gov.uk/uksi/1998/3132/part/47> (current to
11 December 2026) has no differences of substance from the justice.gov.uk
page. It was last amended by S.I. 2014/407 ("the County Court" in
r 47.15(1), 22 April 2014). PD 47 para 14.1 still gives £75,000.

r 47.15(2) reads "the parties must comply with the procedure set out in
Part 47 as modified by paragraph 14 Practice Direction 47" on both sites and
in S.I. 2013/262 as made. The word "of" is missing before "Practice
Direction 47" [QA r47-15-2].
-/

namespace CPR
namespace Part47

open Date Part02

/-! ### r 47.15: provisional assessment -/

/-- PD 47 para 14.1: the amount referred to in r 47.15(1) is £75,000
(in pence). -/
def provisionalAssessmentLimit : Nat := 7500000

/-- r 47.15(1): provisional assessment applies to proceedings commenced on
or after 1 April 2013. -/
def provisionalAssessmentStart : Date := Date.ofYMD 2013 4 1

/-- The facts that decide whether r 47.15 applies. -/
structure ProvisionalCase where
  /-- The detailed assessment proceedings were commenced in the High Court
  or the County Court. -/
  highCourtOrCountyCourt : Bool
  /-- The date the detailed assessment proceedings were commenced. -/
  commenced : Date
  /-- The costs claimed in the bill, in pence. -/
  costsClaimed : Nat
  deriving DecidableEq, Repr

/-- r 47.15(1) and PD 47 para 14.1: provisional assessment applies to
assessments in the High Court or County Court, commenced on or after
1 April 2013, where the costs claimed are £75,000 or less.

Modelling choice: "the costs claimed" is the total of the bill as served,
compared in pence (PD 47 para 14.1 does not say whether VAT is included; the
input is whatever figure the court takes). -/
abbrev ProvisionalCase.applies (c : ProvisionalCase) : Prop :=
  c.highCourtOrCountyCourt = true ∧ provisionalAssessmentStart.num ≤ c.commenced.num ∧
    c.costsClaimed ≤ provisionalAssessmentLimit

example : (ProvisionalCase.mk true (Date.ofYMD 2024 5 2) 7500000).applies := by
  decide
example : ¬ (ProvisionalCase.mk true (Date.ofYMD 2024 5 2) 7500001).applies := by
  decide
/-- Proceedings commenced on 31 March 2013, the day before the start date, are
outside r 47.15. -/
example : ¬ (ProvisionalCase.mk true (Date.ofYMD 2013 3 31) 100000).applies := by
  decide

/-- r 47.15(5): the cap on costs of a provisional assessment that goes no
further: £1,500 (in pence), excluding the costs of drafting the bill. -/
def provisionalCostsCap : Nat := 150000

/-- r 47.15(5): the most the court will award a party as costs of the
assessment where it goes no further than provisional assessment: the costs
claimed (excluding drafting the bill) up to £1,500, with VAT on that sum at
`vatPercent`, plus court fees paid. -/
def provisionalCostsAward (claimedExDrafting vatPercent courtFees : Nat) : Nat :=
  let base := min claimedExDrafting provisionalCostsCap
  base + base * vatPercent / 100 + courtFees

/-- **r 47.15(5)**: however much is claimed, the award (VAT and fees aside)
never exceeds £1,500; at 20% VAT it never exceeds £1,800 plus court fees. -/
theorem provisionalCostsAward_le (claimed fees : Nat) :
    provisionalCostsAward claimed 0 fees ≤ provisionalCostsCap + fees ∧
    provisionalCostsAward claimed 20 fees ≤ 180000 + fees := by
  simp only [provisionalCostsAward, provisionalCostsCap]
  constructor <;> omega

example : provisionalCostsAward 400000 20 0 = 180000 := by decide

/-- After a provisional assessment (r 47.15(7)). -/
structure ProvisionalOutcome where
  /-- The day the party received the court's notice and the provisionally
  assessed bill. -/
  noticeReceived : Date
  /-- The day a party filed and served a written request for an oral
  hearing, if any. -/
  requestFiledAndServed : Option Date
  /-- Exceptional circumstances (r 47.15(7), last sentence). -/
  exceptionalCircumstances : Bool
  deriving DecidableEq, Repr

/-- r 47.15(7): the request for an oral hearing was filed and served within
21 days of receipt of the notice. -/
def ProvisionalOutcome.requestInTime (o : ProvisionalOutcome) : Bool :=
  o.requestFiledAndServed.any (fun r => decide (o.noticeReceived.num ≤ r.num ∧
    r.num ≤ o.noticeReceived.num + 21))

/-- r 47.15(7): with no request in time, the provisional assessment binds the
parties, save in exceptional circumstances.

Modelling choice: "within 21 days of the receipt" is read as "within 21 days
after", i.e. by the 21st day after receipt (r 2.8 clear days). -/
abbrev ProvisionalOutcome.binding (o : ProvisionalOutcome) : Prop :=
  o.requestInTime = false ∧ o.exceptionalCircumstances = false

/-- `requestInTime` is the r 2.8 "within 21 days after" test. -/
theorem ProvisionalOutcome.requestInTime_iff (cal : Calendar) (o : ProvisionalOutcome) (r : Date)
    (h : o.requestFiledAndServed = some r) :
    o.requestInTime = true ↔ withinDaysAfter cal 21 o.noticeReceived r := by
  rw [withinDaysAfter_long cal (by decide)]
  simp [requestInTime, h]

/-- Dated example: notice received 3 June 2024; a request on 25 June 2024 is
late, and the assessment binds. -/
example : (ProvisionalOutcome.mk (Date.ofYMD 2024 6 3) (some (Date.ofYMD 2024 6 25)) false).binding := by
  decide
example : ¬ (ProvisionalOutcome.mk (Date.ofYMD 2024 6 3) (some (Date.ofYMD 2024 6 24)) false).binding := by
  decide

/-- r 47.15(8): contents of the written request. -/
structure OralHearingRequest where
  /-- (a) identifies the items in the provisional assessment to be reviewed. -/
  identifiesItems : Bool
  /-- (b) gives a time estimate for the hearing. -/
  timeEstimate : Bool
  deriving DecidableEq, Repr

abbrev OralHearingRequest.complete (r : OralHearingRequest) : Prop :=
  r.identifiesItems = true ∧ r.timeEstimate = true

/-- r 47.15(9): the court gives at least 14 days' notice of the hearing; a
notice given on day `noticeOn` of a hearing on day `hearing` complies. -/
abbrev oralHearingNoticeSufficient (cal : Calendar) (hearing noticeOn : Date) : Prop :=
  atLeastDaysBefore cal 14 hearing noticeOn

/-- **r 47.15(9)**: at least 14 clear days, so a hearing on day h needs notice
on or before day h − 15. -/
theorem oralHearingNoticeSufficient_iff (cal : Calendar) (h g : Date) :
    oralHearingNoticeSufficient cal h g ↔ g.num + 15 ≤ h.num :=
  atLeastDaysBefore_long cal (by decide) h g

/-- Which side requested the oral hearing. -/
inductive Side
  | receiving
  | paying
  deriving DecidableEq, Repr

/-- r 47.15(10)(a): the adjustment in the requesting party's own favour (in
pence): an increase for the receiving party, a reduction for the paying
party; zero if the hearing went against it. -/
def adjustmentInFavour (s : Side) (provisional final : Nat) : Nat :=
  match s with
  | .receiving => final - provisional
  | .paying => provisional - final

/-- r 47.15(10)(a): the adjustment is 20% or more of the sum provisionally
assessed.

Modelling choice: "the sum provisionally assessed" is the whole bill as
provisionally assessed, not just the items taken to the hearing. -/
abbrev achievesTwentyPercent (s : Side) (provisional final : Nat) : Prop :=
  provisional ≤ 5 * adjustmentInFavour s provisional final

/-- r 47.15(10): the party that requested the oral hearing pays its costs
unless it achieves a 20% adjustment in its favour or the court orders
otherwise. -/
abbrev requesterPaysHearingCosts (s : Side) (provisional final : Nat)
    (courtOrdersOtherwise : Bool) : Prop :=
  ¬ achievesTwentyPercent s provisional final ∧ courtOrdersOtherwise = false

/-- **r 47.15(10)**: a requesting party that gains nothing at the oral
hearing (and has no contrary order) pays the costs of it. -/
theorem requester_without_gain_pays (s : Side) (p : Nat) (hp : 0 < p) :
    requesterPaysHearingCosts s p p false := by
  cases s <;> simp only [requesterPaysHearingCosts, achievesTwentyPercent, adjustmentInFavour] <;>
    exact ⟨by omega, trivial⟩

/-- **r 47.15(10)**: a receiving party who requested the hearing and ends up
with less than the provisional figure always pays (absent an order). -/
theorem receiving_reduced_pays (p f : Nat) (hf : f ≤ p) (hp : 0 < p) :
    requesterPaysHearingCosts .receiving p f false := by
  simp only [requesterPaysHearingCosts, achievesTwentyPercent, adjustmentInFavour]
  exact ⟨by omega, trivial⟩

/-- Example: a bill is provisionally assessed at £10,000, and the paying party
requests the oral hearing. If the bill is reduced to £8,000 (exactly 20%),
the paying party does not pay the costs of the hearing. If it is reduced
only to £8,000.01, the paying party pays them. -/
example : ¬ requesterPaysHearingCosts .paying 1000000 800000 false := by decide
example : requesterPaysHearingCosts .paying 1000000 800001 false := by decide

/-- r 47.15(6): the court may at any time list the matter for a hearing,
after which it proceeds under r 47.14 without modification. -/
inductive AssessmentRoute
  | provisional
  | hearingUnderR47_14
  deriving DecidableEq, Repr

/-- r 47.15(1), (6): the route an assessment takes. -/
def assessmentRoute (c : ProvisionalCase) (unsuitableDirection : Bool) : AssessmentRoute :=
  if c.applies ∧ unsuitableDirection = false then .provisional else .hearingUnderR47_14

/-- Bills over £75,000 always go to a hearing under r 47.14. -/
theorem large_bill_hearing (c : ProvisionalCase) (b : Bool) (h : provisionalAssessmentLimit < c.costsClaimed) :
    assessmentRoute c b = .hearingUnderR47_14 := by
  have : ¬ (c.applies ∧ b = false) := fun ⟨⟨_, _, h'⟩, _⟩ => by omega
  simp [assessmentRoute, this]

end Part47
end CPR
