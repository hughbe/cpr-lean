import CPR.Part03.Costs
import CPR.Part44.QOCS
import CPR.Part51.Main

/-!
# Practice Direction 51ZG3: Pilot scheme for certain High Court qualified one-way costs shifting (QOCS) cases

Supplements CPR Part 51 (a pilot scheme under r 51.2), modifying Part 3
Section II and Practice Direction 3D.

Source: <https://www.justice.gov.uk/practice-direction-51zg3-pilot-scheme-for-certain-high-court-qualified-one-way-costs-shifting-qocs-cases>,
page "Updated: Monday, 7 April 2025", as served on 18 December 2026.
Practice directions are not published on legislation.gov.uk, so the
justice.gov.uk page is the only published text. The rules it modifies
(rr 3.12–3.18) and r 44.13 are read from legislation.gov.uk (SI 1998/3132, up
to date to 14 Dec 2026) through `CPR/Part03/Costs.lean` and
`CPR/Part44/QOCS.lean`.

| Para | Subject                                                     | Status |
|------|-------------------------------------------------------------|--------|
| 1    | The pilot; claims issued from 6 April 2025 to 5 April 2028  | formalised |
| 2    | Section II of Part 3 and PD 3D apply as modified; rr 3.13–3.14 disapplied | formalised (`pilot`) |
| 3    | Definitions: relevant claim; Precedents Z, RZ and TZ         | formalised |
| 4    | Simplified costs budget 21 days before the first CMC         | formalised |
| 5    | Notice 21 days before that para 6 should not apply           | formalised |
| 6    | Defendant's simplified budget discussion report 14 days before | formalised |
| 7    | No costs management order for the defendant's costs unless necessary | formalised |
| 8    | Directions at the first CMC                                 | formalised (the options as a type) |
| 9    | rr 3.15–3.18 apply to simplified budgets                    | formalised (`pilot`) |
| 10   | Where no costs management order is made: Part 44, PD 44 paras 3.2–3.7; updated budgets | formalised |
| 11   | Sanctions                                                   | formalised (the court-fees limit as a cap) |

Counts: 11 formalised, 0 partial, 0 structural, 0 omitted.

## Source check

The rules cited (rr 3.13–3.18, 44.13) are current on legislation.gov.uk to
14 December 2026. Points in the text:

* [QA pd51zg3-para1] Para 1 reads "establishes a pilot schemes", mixing the
  singular and the plural.
* [QA pd51zg3-para3-a] Para 3(a) defines a relevant claim as a Part 7
  multi-track claim in the Manchester or Birmingham District Registry "to
  which rule 44.13 ... applies". Unlike PD 51ZG1 para 3(a) and PD 51ZG2
  para 3(a)(i), it does not require that Section II of Part 3 applies. Para 2
  then applies Section II "save as modified", so the pilot reaches claims
  that r 3.12(1) takes out of costs management, such as a personal injury
  claim made by a child (`child_claim_relevant`).
* [QA pd51zg3-para5] Para 5 speaks of notice of an intention "to seek a
  direction for either— (a) a split trial or a preliminary issue trial; or
  (b) that the litigation can only be conducted justly and at proportionate
  cost if the court manages costs using Precedent H". Limb (b) does not
  follow from the words "a direction for" (`NoticeGround`).
* [QA pd51zg3-para10-b] Para 10(b) has the wording of PD 51ZG1 para 9(b):
  "no later than 28 days before— ... (iii)7 days before any pre-trial
  review, whichever is the earlier", which read literally gives 28 days
  before the day 7 days before the review (`para10b_readings_differ`). In
  the same list, limb (i) has no closing semicolon, and the "and" after
  sub-paragraph (a) is repeated after (b).
-/

namespace CPR
namespace PD51ZG3

open Date Part02 Calendar Part03.CostsManagement

abbrev ew := Calendar.englandWales
abbrev ymd := Date.ofYMD

/-- Para 1: relevant claims are those issued on or after 6 April 2025 and
before 6 April 2028. -/
def issuePeriod : Part51.Period := ⟨ymd 2025 4 6, ymd 2028 4 5⟩

/-- Para 3(a): where the claim is proceeding. -/
inductive Venue
  | manchesterDistrictRegistry
  | birminghamDistrictRegistry
  | other
  deriving DecidableEq, Repr

def Venue.inPilot : Venue → Bool
  | .other => false
  | _ => true

/-- A claim for the purposes of the pilot. -/
structure Claim where
  /-- The r 3.12 facts (`commenced` is the issue date). -/
  cm : Part03.CostsManagement.Claim
  /-- The r 44.13 facts. -/
  qocs : Part44.QOCS.Scope
  venue : Venue

/-- Para 3(a): a relevant claim.

[QA pd51zg3-para3-a] Modelling choice: the definition is applied as printed,
without a condition that Section II of Part 3 applies. -/
abbrev Claim.relevant (c : Claim) : Prop :=
  c.cm.part7 = true ∧ c.cm.multiTrack = true ∧ c.qocs.applies ∧ c.venue.inPilot = true ∧
    issuePeriod.contains c.cm.commenced

/-- Every relevant claim is a QOCS claim. -/
theorem relevant_is_qocs (c : Claim) (h : c.relevant) : c.qocs.applies := h.2.2.1

/-- [QA pd51zg3-para3-a] A child's personal injury claim for £200,000 issued
in the Manchester District Registry on Tuesday 4 May 2027 is a relevant
claim, though r 3.12(1)(c) excludes it from Section II. -/
def childClaim : Claim :=
  { cm := { part7 := true, multiTrack := true, commenced := ymd 2027 5 4,
            value := .quantified 200000, childClaim := true, childExceptionLifted := false,
            fixedOrScaleCosts := false, courtOrderedDisapplication := false,
            courtOrderedApplication := false },
    qocs := ⟨true, false, false, false, false⟩,
    venue := .manchesterDistrictRegistry }

theorem child_claim_relevant : childClaim.relevant ∧ ¬ childClaim.cm.sectionApplies := by
  decide

/-! ## Paras 4–7 -/

/-- Para 4: the simplified costs budget, at least 21 days before the first
CMC (as r 3.13(1)(b), `Part03.CostsManagement.budgetInTime`). The duty is on
every party except a litigant in person, and applies unless the court orders
otherwise; those two conditions are not parameters here. -/
abbrev budgetInTime (cal : Calendar) (cmc d : Date) : Prop :=
  Part03.CostsManagement.budgetInTime cal cmc d

/-- Para 5: the directions a party may give notice of seeking.

[QA pd51zg3-para5] Limb (b) is read as a direction that the court manage
costs using Precedent H. -/
inductive NoticeGround
  /-- (a) a split trial or a preliminary issue trial. -/
  | splitOrPreliminaryTrial
  /-- (b) costs management using Precedent H. -/
  | precedentH
  deriving DecidableEq, Repr

/-- Para 5: notice to the court and every other party, at least 21 days before
the first CMC. -/
structure Notice where
  ground : NoticeGround
  given : Date
  toCourtAndAllParties : Bool
  deriving DecidableEq, Repr

/-- Para 5: whether para 6 applies, given any notices and any contrary order.
A notice displaces para 6 only if given in time to the court and every other
party. -/
def para6Applies (cal : Calendar) (cmc : Date) (notices : List Notice)
    (courtOrdersOtherwise : Bool) : Bool :=
  courtOrdersOtherwise ||
    !(notices.any fun n => n.toCourtAndAllParties &&
        decide (atLeastDaysBefore cal 21 cmc n.given))

/-- Para 6: the defendant's simplified budget discussion report, at least 14
days before the first CMC. -/
abbrev reportInTime (cal : Calendar) (cmc d : Date) : Prop :=
  atLeastDaysBefore cal 14 cmc d

theorem reportInTime_iff (cal : Calendar) (cmc d : Date) :
    reportInTime cal cmc d ↔ d.num + 15 ≤ cmc.num :=
  atLeastDaysBefore_long cal (by decide) _ _

/-- First CMC on Tuesday 2 November 2027: notice under para 5 is due by
Monday 11 October; the defendant's report by Monday 18 October. -/
example : para6Applies ew (ymd 2027 11 2) [⟨.precedentH, ymd 2027 10 11, true⟩] false = false := by
  decide
example : para6Applies ew (ymd 2027 11 2) [⟨.precedentH, ymd 2027 10 12, true⟩] false = true := by
  decide
example : reportInTime ew (ymd 2027 11 2) (ymd 2027 10 18) := by decide
example : ¬ reportInTime ew (ymd 2027 11 2) (ymd 2027 10 19) := by decide

/-- Para 7: a costs management order for the defendant's costs only if the
litigation can otherwise not be conducted justly and at proportionate
cost. -/
def mayManageDefendantCosts (onlyJustWithCMO : Bool) : Bool := onlyJustWithCMO

/-- Para 8: the costs management directions the court may give. -/
inductive Direction
  /-- (a) no costs management order. -/
  | noOrder
  /-- (b) manage the claimant's costs on the claimant's simplified budget. -/
  | claimantSimplified
  /-- (c) directions for either or both parties: Precedent H or an updated
  simplified budget, and a costs management conference before the same or
  another judge. -/
  | further (claimant defendant : Bool)
  deriving DecidableEq, Repr

/-- Paras 7–8: a direction managing the defendant's costs needs the para 7
finding.

Modelling choice: para 7 restricts "a costs management order in respect of
the Defendant's costs", and para 8(c) speaks of "costs management
directions in respect of" the defendant. A para 8(c) direction in respect of
the defendant is treated as subject to para 7. -/
def Direction.allowed (d : Direction) (onlyJustWithCMO : Bool) : Bool :=
  match d with
  | .further _ true => mayManageDefendantCosts onlyJustWithCMO
  | _ => true

/-! ## Paras 2 and 9: the pilot under r 51.2 -/

inductive Provision
  | r3_13 | r3_14 | r3_15 | r3_15A | r3_16 | r3_17 | r3_18 | other
  deriving DecidableEq, Repr

def provides : Provision → Part51.Effect
  | .r3_13 | .r3_14 => .disapplied
  | .r3_15 | .r3_15A | .r3_16 | .r3_17 | .r3_18 => .modified
  | .other => .unchanged

/-- The pilot as a `Part51.TemporaryPD`; the date it was made is a parameter.
Modelling choice: the issue period of para 1 is the specified period. -/
def pilot (made : Date) : Part51.TemporaryPD Venue Provision where
  ground := .pilot
  purpose := ⟨true, false⟩
  made := made
  periods := [issuePeriod]
  courts := Venue.inPilot
  provides := provides

example : (pilot (ymd 2025 3 1)).effectOn (ymd 2027 5 4) .birminghamDistrictRegistry .r3_13 =
    .disapplied := by decide

/-! ## Para 10: where no costs management order is made -/

/-- The earliest date in a list, if the list is not empty. -/
def earliest : List Date → Option Date
  | [] => none
  | d :: ds => match earliest ds with
    | none => some d
    | some e => some (if d.num ≤ e.num then d else e)

/-- Para 10(b), intended reading. -/
def updatedBudgetIntended (cal : Calendar) (trial window ptr : Option Date) : Option Date :=
  earliest ([trial.bind (lastDayBefore cal 28), window.bind (lastDayBefore cal 28),
    ptr.bind (lastDayBefore cal 7)].filterMap id)

/-- Para 10(b), literal reading [QA pd51zg3-para10-b]: limb (iii) read with
the opening words gives 28 days before the day 7 days before the pre-trial
review.

Modelling choice: "7 days before any pre-trial review" names a day, the
seventh day before the review, and the period of 28 days is counted back
from that day in clear days. -/
def updatedBudgetLiteral (cal : Calendar) (trial window ptr : Option Date) : Option Date :=
  earliest ([trial.bind (lastDayBefore cal 28), window.bind (lastDayBefore cal 28),
    (ptr.map (· - 7)).bind (lastDayBefore cal 28)].filterMap id)

/-- [QA pd51zg3-para10-b] Trial on Monday 1 November 2027, pre-trial review
on Monday 4 October 2027: the intended reading gives Sunday 26 September
2027 (at least 7 days before the review); the literal reading gives Sunday
29 August 2027 (at least 28 days before Monday 27 September). -/
theorem para10b_readings_differ :
    updatedBudgetIntended ew (some (ymd 2027 11 1)) none (some (ymd 2027 10 4)) =
        some (ymd 2027 9 26) ∧
      updatedBudgetLiteral ew (some (ymd 2027 11 1)) none (some (ymd 2027 10 4)) =
        some (ymd 2027 8 29) := by decide

/-- Without a pre-trial review the readings agree: 28 days before trial. -/
example : updatedBudgetIntended ew (some (ymd 2027 11 1)) none none = some (ymd 2027 10 3) := by
  decide
example : updatedBudgetLiteral ew (some (ymd 2027 11 1)) none none = some (ymd 2027 10 3) := by
  decide

/-! ## Para 11: sanctions -/

/-- Para 11: one sanction the court may impose on a party in default is to
limit the recovery of the costs to be incurred to the applicable court fees.
The recoverable amount is then the smaller of the two figures. -/
def limitedToCourtFees (costsToBeIncurred courtFees : Nat) : Nat := min costsToBeIncurred courtFees

/-! ## Weekdays named above -/

example : (ymd 2027 5 4).weekday = .tuesday ∧ (ymd 2027 11 2).weekday = .tuesday ∧
    (ymd 2027 10 11).weekday = .monday ∧ (ymd 2027 10 18).weekday = .monday ∧
    (ymd 2027 11 1).weekday = .monday ∧ (ymd 2027 10 4).weekday = .monday ∧
    (ymd 2027 9 26).weekday = .sunday ∧ (ymd 2027 8 29).weekday = .sunday ∧
    (ymd 2027 9 27).weekday = .monday := by decide

end PD51ZG3
end CPR
