import CPR.Part03.Costs
import CPR.Part51.Main

/-!
# Practice Direction 51ZG1: Pilot scheme for cost budgeting in business and property claims

Supplements CPR Part 51 (a pilot scheme under r 51.2), modifying Part 3
Section II and Practice Direction 3D.

Source: <https://www.justice.gov.uk/practice-direction-51zg1-pilot-scheme-for-cost-budgeting-in-certain-business-and-property-courts-and-certain-business-and-property-work-in-the-county-court>,
page "Updated: Thursday, 1 October 2026", as served on 18 December 2026.
Practice directions are not published on legislation.gov.uk, so the
justice.gov.uk page is the only published text. The rules it modifies
(rr 3.12–3.18) are read from legislation.gov.uk (SI 1998/3132, up to date to
14 Dec 2026) through `CPR/Part03/Costs.lean`.

| Para | Subject                                                     | Status |
|------|-------------------------------------------------------------|--------|
| 1    | The pilot; claims issued from 6 April 2025 to 5 April 2028  | formalised |
| 2    | Section II of Part 3 and PD 3D apply as modified; rr 3.13–3.14 disapplied | formalised (`pilot`) |
| 3    | Definitions: relevant claim; Precedents Z, RZ and TZ         | formalised |
| 4    | Simplified costs budget 21 days before the first CMC         | formalised |
| 5    | Claims treated as worth £1 million or more                  | formalised |
| 6    | Claims of £1 million or more: costs management only if necessary; directions; hearing within 35 days | formalised |
| 7    | Claims under £1 million: report 7 days before; costs management order unless r 3.15(2) | formalised |
| 8    | rr 3.15–3.18 apply to simplified budgets                    | formalised (`pilot`) |
| 9    | Where no costs management order is made: PD 44 paras 3.2–3.7; updated budgets | formalised |
| 10   | Sanctions                                                   | formalised (the court-fees limit as a cap) |

Counts: 10 formalised, 0 partial, 0 structural, 0 omitted.

## Source check

The rules cited (rr 3.13–3.18 and Section II of Part 3) are current on
legislation.gov.uk to 14 December 2026. Points in the text:

* [QA pd51zg1-para7-a] Para 7(a) requires a "simplified costs budget report".
  The practice direction defines no such document; para 3(c) defines the
  "simplified budget discussion report" (Precedent RZ), which PD 51ZG2
  para 5 requires in the same words (`reportInTime`).
* [QA pd51zg1-para9-b] Para 9(b) requires an updated simplified costs budget
  "no later than 28 days before— (i) the start of the trial; (ii) the start of
  any trial window; or (iii) 7 days before any pre-trial review, whichever is
  the earlier". Read with the opening words, limb (iii) gives "28 days before
  7 days before any pre-trial review" (`updatedBudgetLiteral`). The intended
  reading appears to be 7 days before any pre-trial review
  (`updatedBudgetIntended`). For a trial on Monday 1 November 2027 with a
  pre-trial review on Monday 4 October 2027 the two readings give 29 August
  and 26 September 2027 (`para9b_readings_differ`).

r 2.8 applies to periods set by a practice direction (r 2.8(1)(b)). The
periods of 21, 7 and 28 days before an event are counted in clear days
(r 2.8(2)–(3)). The last day for a step that must be taken no later than 28
days before an event is therefore the 29th day before the event.
-/

namespace CPR
namespace PD51ZG1

open Date Part02 Calendar Part03.CostsManagement

abbrev ew := Calendar.englandWales
abbrev ymd := Date.ofYMD

/-! ## Para 1: the pilot period -/

/-- Para 1: relevant claims are those issued on or after 6 April 2025 and
before 6 April 2028. -/
def issuePeriod : Part51.Period := ⟨ymd 2025 4 6, ymd 2028 4 5⟩

abbrev issuedInPilot (issued : Date) : Prop := issuePeriod.contains issued

example : issuedInPilot (ymd 2025 4 6) := by decide
example : ¬ issuedInPilot (ymd 2028 4 6) := by decide

/-! ## Para 3: relevant claims -/

/-- Para 3(a)(ii): the County Court hearing centres in the pilot. -/
inductive CountyCourtCentre
  | centralLondon | birmingham | bristol | cardiff | manchester | newcastle | leeds | liverpool
  | other
  deriving DecidableEq, Repr

/-- Where the claim is proceeding. -/
inductive Venue
  /-- Para 3(a)(i): a claim in the Business and Property Division of the
  High Court (Part 57A as substituted by S.I. 2026/817, 1 October 2026). -/
  | businessAndPropertyCourts
  /-- Para 3(a)(ii): Business and Property work in the County Court at a
  hearing centre. -/
  | countyCourtBP (c : CountyCourtCentre)
  /-- Anywhere else. -/
  | other
  deriving DecidableEq, Repr

def Venue.inPilot : Venue → Bool
  | .businessAndPropertyCourts => true
  | .countyCourtBP .other => false
  | .countyCourtBP _ => true
  | .other => false

/-- A claim for the purposes of the pilot. The Part 3 facts are reused. -/
structure Claim where
  /-- The r 3.12 facts (`commenced` is the issue date). -/
  cm : Part03.CostsManagement.Claim
  venue : Venue
  /-- Para 5: the claim seeks only non-monetary relief. -/
  nonMonetaryOnly : Bool
  /-- Para 5: the parties cannot agree whether the value is £1 million or
  more. -/
  valueDisputed : Bool
  /-- Para 5: the court has ordered that the claim is not to be treated as
  having a value of £1 million or more. -/
  courtOrderedOtherwiseOnValue : Bool

/-- Para 3(a): a relevant claim: a Part 7 multi-track claim to which
Section II of Part 3 and PD 3D apply, proceeding in a pilot venue, issued in
the pilot period. -/
abbrev Claim.relevant (c : Claim) : Prop :=
  c.cm.part7 = true ∧ c.cm.multiTrack = true ∧ c.cm.sectionApplies ∧
    c.venue.inPilot = true ∧ issuedInPilot c.cm.commenced

/-- A claim for £10 million or more issued in the pilot period is never a
relevant claim, because r 3.12(1)(a) takes it out of Section II (unless the
court orders under r 3.12(1A)). -/
theorem ten_million_not_relevant (c : Claim) (p : Nat) (hv : c.cm.value = .quantified p)
    (hp : tenMillion ≤ p) (ho : c.cm.courtOrderedApplication = false)
    (hi : issuedInPilot c.cm.commenced) : ¬ c.relevant := by
  rintro ⟨-, -, hs, -, -⟩
  have hd : valueExceptionStart.num ≤ c.cm.commenced.num := by
    have := hi.1; simp only [Date.le_iff] at this
    exact Nat.le_trans (by decide) this
  exact Part03.CostsManagement.Claim.not_applies_ten_million c.cm p hd hv hp ho hs

/-- Para 3(b)–(d): the pilot's forms. -/
inductive Precedent
  /-- Simplified costs budget. -/
  | Z
  /-- Simplified budget discussion report. -/
  | RZ
  /-- Variation of a simplified costs budget. -/
  | TZ
  /-- The ordinary forms, still used where the court directs (para 6(b)). -/
  | H | R | T
  deriving DecidableEq, Repr

/-! ## Para 5: claims treated as worth £1 million or more -/

/-- £1 million, in pounds. -/
def oneMillion : Nat := 1000000

/-- Para 5: the claim contains no statement of value, seeks only
non-monetary relief, or the parties cannot agree whether its value is
£1 million or more.

Modelling choice: a claim "contains ... no statement of value" when the
claim form states no sum and no value (`unquantified none`). -/
def Claim.para5Applies (c : Claim) : Bool :=
  c.nonMonetaryOnly || c.valueDisputed ||
    match c.cm.value with
    | .unquantified none => true
    | _ => false

/-- The value stated in the claim is £1 million or more. -/
def Claim.statedMillionPlus (c : Claim) : Bool :=
  match c.cm.value with
  | .quantified p => decide (oneMillion ≤ p)
  | .unquantified none => false
  | .unquantified (some p) => decide (oneMillion ≤ p)

/-- Para 5: whether the claim is treated as having a value of £1 million or
more. A claim within para 5 is so treated "unless the court orders
otherwise".

Modelling choice: where the court orders otherwise, the claim is treated by
its stated value, and as under £1 million if it states none. -/
def Claim.millionPlus (c : Claim) : Bool :=
  (c.para5Applies && !c.courtOrderedOtherwiseOnValue) || c.statedMillionPlus

/-- Para 5: a claim for non-monetary relief only is treated as worth
£1 million or more unless the court orders otherwise. -/
theorem non_monetary_million_plus (c : Claim) (h : c.nonMonetaryOnly = true)
    (ho : c.courtOrderedOtherwiseOnValue = false) : c.millionPlus = true := by
  simp [Claim.millionPlus, Claim.para5Applies, h, ho]

/-- Where the court orders otherwise under para 5 and the stated value is
under £1 million, the claim is in the lower band of para 7. -/
theorem ordered_otherwise_lower_band (c : Claim) (ho : c.courtOrderedOtherwiseOnValue = true)
    (hs : c.statedMillionPlus = false) : c.millionPlus = false := by
  simp [Claim.millionPlus, ho, hs]

/-! ## Para 4: simplified costs budgets -/

/-- Para 4: a simplified costs budget filed and served on `d` is in time for a
first case management conference on `cmc`. This is the r 3.13(1)(b) test,
which `Part03.CostsManagement.budgetInTime` models. -/
abbrev budgetInTime (cal : Calendar) (cmc d : Date) : Prop :=
  Part03.CostsManagement.budgetInTime cal cmc d

/-- Para 4: who must file (unless the court orders otherwise). -/
def mustFileBudget (litigantInPerson courtOrderedOtherwise : Bool) : Bool :=
  !litigantInPerson && !courtOrderedOtherwise

/-! ## Para 6: claims of £1 million or more -/

/-- Para 6(a): the court manages costs only if satisfied that the litigation
can be conducted justly and at proportionate cost only with a costs
management order. -/
def mayManageCostsHigh (onlyJustWithCMO : Bool) : Bool := onlyJustWithCMO

/-- Para 6(b): the directions on costs management the court may give. -/
inductive HighValueDirection
  /-- (i) manage costs on the simplified costs budget. -/
  | useSimplified
  /-- (ii) a Precedent H budget or an updated simplified budget. -/
  | precedentHOrUpdated
  /-- (iii) a budget discussion report or a simplified one. -/
  | discussionReport
  /-- (iv) a costs management conference or a costs and case management
  conference. -/
  | listConference
  deriving DecidableEq, Repr

/-- Para 6(b)(iv): unless the court orders otherwise, the hearing is listed
within 35 days of the first case management conference. -/
abbrev conferenceInTime (cal : Calendar) (cmc hearing : Date) : Prop :=
  withinDaysAfter cal 35 cmc hearing

/-- First CMC on Monday 7 June 2027: a costs management conference may be
listed up to Monday 12 July 2027. -/
example : conferenceInTime ew (ymd 2027 6 7) (ymd 2027 7 12) := by decide
example : ¬ conferenceInTime ew (ymd 2027 6 7) (ymd 2027 7 13) := by decide

/-! ## Para 7: claims under £1 million -/

/-- Para 7(a): the report is filed and served at least 7 days before the
first CMC (the r 3.13(2) test, `Part03.CostsManagement.bdrInTime`).

[QA pd51zg1-para7-a] Para 7(a) names a "simplified costs budget report";
the model reads it as the simplified budget discussion report of para 3(c).
-/
abbrev reportInTime (cal : Calendar) (cmc d : Date) : Prop :=
  Part03.CostsManagement.bdrInTime cal cmc d

/-- Para 7(a): each represented party must, and each litigant in person may,
file the report where served with a simplified costs budget. -/
def mustFileReport (litigantInPerson servedWithBudget : Bool) : Bool :=
  !litigantInPerson && servedWithBudget

/-- Para 7(b) with r 3.15(2): the court makes a costs management order unless
satisfied that one is not required. -/
def mustMakeCMOLow (satisfiedWithoutCMO : Bool) : Bool :=
  Part03.CostsManagement.mustMakeCMO true satisfiedWithoutCMO

/-- Whether a costs management order is required for a relevant claim, by
value band: under para 6 the order needs a positive finding; under para 7 it
is made unless the court finds it unnecessary. -/
def cmoMade (c : Claim) (onlyJustWithCMO satisfiedWithoutCMO : Bool) : Bool :=
  if c.millionPlus then mayManageCostsHigh onlyJustWithCMO else mustMakeCMOLow satisfiedWithoutCMO

/-- Where the court makes neither finding, a claim treated as worth £1 million
or more is not costs managed, and a smaller claim is. -/
theorem default_by_value (c : Claim) :
    cmoMade c false false = !c.millionPlus := by
  unfold cmoMade
  cases c.millionPlus <;> rfl

/-! ## Paras 2 and 8: the pilot as a practice direction under r 51.2 -/

/-- The provisions of Part 3 the pilot touches. -/
inductive Provision
  | r3_13 | r3_14 | r3_15 | r3_15A | r3_16 | r3_17 | r3_18 | other
  deriving DecidableEq, Repr

/-- Paras 2 and 8: rr 3.13 and 3.14 do not apply; rr 3.15–3.18 apply with
references to a budget including a simplified costs budget and references to
Precedent T including Precedent TZ. -/
def provides : Provision → Part51.Effect
  | .r3_13 | .r3_14 => .disapplied
  | .r3_15 | .r3_15A | .r3_16 | .r3_17 | .r3_18 => .modified
  | .other => .unchanged

/-- The pilot as a `Part51.TemporaryPD`. The date it was made is not printed
on the page, so it is a parameter. The period is the issue period of para 1.

Modelling choice: para 1 defines relevant claims by issue date; the model
treats the issue period as the period specified under r 51.2(a). -/
def pilot (made : Date) : Part51.TemporaryPD Venue Provision where
  ground := .pilot
  purpose := ⟨true, false⟩
  made := made
  periods := [issuePeriod]
  courts := Venue.inPilot
  provides := provides

/-- r 3.14 (budget treated as court fees only) does not apply to a claim in a
pilot venue issued on 5 January 2026, a day in the issue period; para 10
replaces it with a discretion. -/
example : (pilot (ymd 2025 3 1)).effectOn (ymd 2026 1 5) .businessAndPropertyCourts .r3_14 =
    .disapplied := by decide
/-- Outside the pilot venues the Part 3 rules apply unchanged. -/
example : (pilot (ymd 2025 3 1)).effectOn (ymd 2026 1 5) (.countyCourtBP .other) .r3_14 =
    .unchanged := by decide

/-! ## Para 9: where no costs management order is made -/

/-- The earliest of a list of dates. -/
def earliest : List Date → Option Date
  | [] => none
  | d :: ds => match earliest ds with
    | none => some d
    | some e => some (if d.num ≤ e.num then d else e)

/-- Para 9(b), intended reading: the last day for an updated simplified costs
budget is the earliest of the last day at least 28 days before the start of
the trial, at least 28 days before the start of any trial window, and at
least 7 days before any pre-trial review. -/
def updatedBudgetIntended (cal : Calendar) (trial window ptr : Option Date) : Option Date :=
  earliest ([trial.bind (lastDayBefore cal 28), window.bind (lastDayBefore cal 28),
    ptr.bind (lastDayBefore cal 7)].filterMap id)

/-- Para 9(b), literal reading [QA pd51zg1-para9-b]: limb (iii) read with the
opening words gives 28 days before the day 7 days before the pre-trial
review.

Modelling choice: "7 days before any pre-trial review" names a day, the
seventh day before the review, and the period of 28 days is counted back
from that day in clear days. -/
def updatedBudgetLiteral (cal : Calendar) (trial window ptr : Option Date) : Option Date :=
  earliest ([trial.bind (lastDayBefore cal 28), window.bind (lastDayBefore cal 28),
    (ptr.map (· - 7)).bind (lastDayBefore cal 28)].filterMap id)

/-- [QA pd51zg1-para9-b] Trial on Monday 1 November 2027 and pre-trial review
on Monday 4 October 2027: the intended reading gives Sunday 26 September
2027 (at least 7 days before the review); the literal reading gives Sunday
29 August 2027 (at least 28 days before Monday 27 September). -/
theorem para9b_readings_differ :
    updatedBudgetIntended ew (some (ymd 2027 11 1)) none (some (ymd 2027 10 4)) =
        some (ymd 2027 9 26) ∧
      updatedBudgetLiteral ew (some (ymd 2027 11 1)) none (some (ymd 2027 10 4)) =
        some (ymd 2027 8 29) := by decide

/-- Without a pre-trial review the readings agree: 28 days before trial. -/
example : updatedBudgetIntended ew (some (ymd 2027 11 1)) none none = some (ymd 2027 10 3) := by
  decide
example : updatedBudgetLiteral ew (some (ymd 2027 11 1)) none none = some (ymd 2027 10 3) := by
  decide

/-! ## Para 10: sanctions -/

/-- Para 10: the sanction the paragraph names, limiting the recoverable costs
to be incurred to the applicable court fees (pence). Other sanctions are a
discretion. -/
def limitedToCourtFees (costsToBeIncurred courtFees : Nat) : Nat := min costsToBeIncurred courtFees

/-- Para 10 is a discretion ("may"); r 3.14, which made the same result
automatic, is disapplied by para 2. -/
theorem r3_14_disapplied (made : Date) :
    (pilot made).provides .r3_14 = .disapplied := rfl

/-! ## Weekdays named above -/

example : (ymd 2027 11 1).weekday = .monday ∧ (ymd 2027 10 4).weekday = .monday ∧
    (ymd 2027 9 26).weekday = .sunday ∧ (ymd 2027 8 29).weekday = .sunday ∧
    (ymd 2027 9 27).weekday = .monday ∧
    (ymd 2027 6 7).weekday = .monday ∧ (ymd 2027 7 12).weekday = .monday := by decide

end PD51ZG1
end CPR
