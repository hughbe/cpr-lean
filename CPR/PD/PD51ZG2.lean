import CPR.Part03.Costs
import CPR.Part44.QOCS
import CPR.Part51.Main

/-!
# Practice Direction 51ZG2: Pilot scheme for costs budgeting in certain claims with a value of less than £1 million

Supplements CPR Part 51 (a pilot scheme under r 51.2), modifying Part 3
Section II and Practice Direction 3D.

Source: <https://www.justice.gov.uk/practice-direction-51zg2-pilot-scheme-for-costs-budgeting-in-certain-claims-with-a-value-of-less-than-1-million>,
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
| 5    | Simplified budget discussion report 7 days before           | formalised |
| 6    | Costs management order unless r 3.15(2)                     | formalised |
| 7    | rr 3.15–3.18 apply to simplified budgets                    | formalised (`pilot`) |
| 8    | Where no costs management order is made: PD 44 paras 3.2–3.7; updated budgets | formalised |
| 9    | Sanctions                                                   | formalised (the court-fees limit as a cap) |

Counts: 9 formalised, 0 partial, 0 structural, 0 omitted.

## Source check

The rules cited (rr 3.13–3.18, 44.13) are current on legislation.gov.uk to
14 December 2026. Points in the text:

* [QA pd51zg2-para3-c] Para 3(c) defines "“simplified budget discussion”
  report". The closing quotation mark comes before "report", so the defined
  term is "simplified budget discussion"; para 5 and PD 51ZG1 para 3(c) use
  "simplified budget discussion report" (`Precedent.RZ`). Para 3(a) reads
  "Part 7 multi track-claim", with the hyphen between "track" and "claim";
  PD 51ZG1 para 3(a) has "Part 7 multi-track claim".
* [QA pd51zg2-para3-a-iv] Para 3(a)(iv) covers a claim "proceeding in the
  County Court at Central London or at the Leeds or Bristol District
  Registries". District registries are offices of the High Court (Senior
  Courts Act 1981 s 99), so the words join a County Court hearing centre and
  High Court registries under "the County Court" (`Venue`).
* [QA pd51zg2-para8-b] Para 8(b) has the same wording as PD 51ZG1 para 9(b):
  "no later than 28 days before— ... (iii) 7 days before any pre-trial
  review, whichever is the earlier", which read literally gives 28 days
  before the day 7 days before the review (`para8b_readings_differ`).
-/

namespace CPR
namespace PD51ZG2

open Date Part02 Calendar Part03.CostsManagement

abbrev ew := Calendar.englandWales
abbrev ymd := Date.ofYMD

/-- Para 1: relevant claims are those issued on or after 6 April 2025 and
before 6 April 2028. -/
def issuePeriod : Part51.Period := ⟨ymd 2025 4 6, ymd 2028 4 5⟩

/-- Para 3(a)(iv): where the claim is proceeding.

[QA pd51zg2-para3-a-iv] Modelling choice: "the Leeds or Bristol District
Registries" is read as the High Court district registries at Leeds and
Bristol. -/
inductive Venue
  | countyCourtCentralLondon
  | leedsDistrictRegistry
  | bristolDistrictRegistry
  | other
  deriving DecidableEq, Repr

def Venue.inPilot : Venue → Bool
  | .other => false
  | _ => true

/-- £1 million, in pounds. -/
def oneMillion : Nat := 1000000

/-- A claim for the purposes of the pilot. -/
structure Claim where
  /-- The r 3.12 facts (`commenced` is the issue date). -/
  cm : Part03.CostsManagement.Claim
  /-- Para 3(a)(ii): the value of the claim (pounds). -/
  value : Nat
  /-- Para 3(a)(iii): r 44.13 facts (qualified one-way costs shifting). -/
  qocs : Part44.QOCS.Scope
  /-- Para 3(a)(iii): PD 51ZG1 applies to the claim (decided under that
  practice direction). -/
  pd51ZG1Applies : Bool
  venue : Venue

/-- Para 3(a): a relevant claim. -/
abbrev Claim.relevant (c : Claim) : Prop :=
  c.cm.part7 = true ∧ c.cm.multiTrack = true ∧ c.cm.sectionApplies ∧ c.value < oneMillion ∧
    c.pd51ZG1Applies = false ∧ ¬ c.qocs.applies ∧ c.venue.inPilot = true ∧
    issuePeriod.contains c.cm.commenced

/-- A personal injury claim is never within this pilot: r 44.13 applies to
it (unless the claimant has a pre-commencement funding arrangement). -/
theorem pi_claim_excluded (c : Claim) (hpi : c.qocs.personalInjury = true)
    (hpd : c.qocs.preActionDisclosure = false) (hf : c.qocs.preCommencementFunding = false) :
    ¬ c.relevant := by
  rintro ⟨-, -, -, -, -, hq, -⟩
  exact hq (by simp [Part44.QOCS.Scope.applies, Part44.QOCS.Scope.inScope, hpi, hpd, hf])

/-- Para 3(b)–(d): the pilot's forms. -/
inductive Precedent
  /-- Simplified costs budget. -/
  | Z
  /-- Simplified budget discussion report. [QA pd51zg2-para3-c] -/
  | RZ
  /-- Variation of a simplified costs budget. -/
  | TZ
  deriving DecidableEq, Repr

/-! ## Paras 4–6 -/

/-- Para 4: the simplified costs budget, at least 21 days before the first
CMC (as r 3.13(1)(b), `Part03.CostsManagement.budgetInTime`). -/
abbrev budgetInTime (cal : Calendar) (cmc d : Date) : Prop :=
  Part03.CostsManagement.budgetInTime cal cmc d

/-- Para 5: the simplified budget discussion report, at least 7 days before
the first CMC. -/
abbrev reportInTime (cal : Calendar) (cmc d : Date) : Prop :=
  Part03.CostsManagement.bdrInTime cal cmc d

/-- Para 5: represented parties served with a simplified budget must file a
report; litigants in person may. -/
def mustFileReport (litigantInPerson servedWithBudget : Bool) : Bool :=
  !litigantInPerson && servedWithBudget

/-- First CMC on Tuesday 2 November 2027: the simplified budget is due by
Monday 11 October and the report by Monday 25 October. -/
example : budgetInTime ew (ymd 2027 11 2) (ymd 2027 10 11) := by decide
example : ¬ budgetInTime ew (ymd 2027 11 2) (ymd 2027 10 12) := by decide
example : reportInTime ew (ymd 2027 11 2) (ymd 2027 10 25) := by decide
example : ¬ reportInTime ew (ymd 2027 11 2) (ymd 2027 10 26) := by decide

/-- Para 6 with r 3.15(2): a costs management order is made unless the court
is satisfied it is not required. -/
def mustMakeCMO (satisfiedWithoutCMO : Bool) : Bool :=
  Part03.CostsManagement.mustMakeCMO true satisfiedWithoutCMO

/-! ## Paras 2 and 7: the pilot under r 51.2 -/

inductive Provision
  | r3_13 | r3_14 | r3_15 | r3_15A | r3_16 | r3_17 | r3_18 | other
  deriving DecidableEq, Repr

/-- Paras 2 and 7. -/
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

/-- For a claim issued on 6 April 2028, the day after the issue period ends,
the pilot leaves r 3.13 unchanged. -/
example : (pilot (ymd 2025 3 1)).effectOn (ymd 2028 4 6) .leedsDistrictRegistry .r3_13 =
    .unchanged := by decide

/-! ## Para 8: where no costs management order is made -/

/-- The earliest of a list of dates. -/
def earliest : List Date → Option Date
  | [] => none
  | d :: ds => match earliest ds with
    | none => some d
    | some e => some (if d.num ≤ e.num then d else e)

/-- Para 8(b), intended reading. -/
def updatedBudgetIntended (cal : Calendar) (trial window ptr : Option Date) : Option Date :=
  earliest ([trial.bind (lastDayBefore cal 28), window.bind (lastDayBefore cal 28),
    ptr.bind (lastDayBefore cal 7)].filterMap id)

/-- Para 8(b), literal reading [QA pd51zg2-para8-b]: limb (iii) read with the
opening words gives 28 days before the day 7 days before the pre-trial
review.

Modelling choice: "7 days before any pre-trial review" names a day, the
seventh day before the review, and the period of 28 days is counted back
from that day in clear days. -/
def updatedBudgetLiteral (cal : Calendar) (trial window ptr : Option Date) : Option Date :=
  earliest ([trial.bind (lastDayBefore cal 28), window.bind (lastDayBefore cal 28),
    (ptr.map (· - 7)).bind (lastDayBefore cal 28)].filterMap id)

/-- [QA pd51zg2-para8-b] Trial window opening Monday 6 March 2028, pre-trial
review Monday 7 February 2028: the intended reading gives Sunday 30 January
2028; the literal reading gives Sunday 2 January 2028 (at least 28 days
before Monday 31 January). -/
theorem para8b_readings_differ :
    updatedBudgetIntended ew none (some (ymd 2028 3 6)) (some (ymd 2028 2 7)) =
        some (ymd 2028 1 30) ∧
      updatedBudgetLiteral ew none (some (ymd 2028 3 6)) (some (ymd 2028 2 7)) =
        some (ymd 2028 1 2) := by decide

/-! ## Para 9: sanctions -/

/-- Para 9: limiting recoverable costs to be incurred to the court fees. -/
def limitedToCourtFees (costsToBeIncurred courtFees : Nat) : Nat := min costsToBeIncurred courtFees

/-! ## Weekdays named above -/

example : (ymd 2027 11 2).weekday = .tuesday ∧ (ymd 2027 10 11).weekday = .monday ∧
    (ymd 2027 10 25).weekday = .monday ∧ (ymd 2028 3 6).weekday = .monday ∧
    (ymd 2028 2 7).weekday = .monday ∧ (ymd 2028 1 30).weekday = .sunday ∧
    (ymd 2028 1 2).weekday = .sunday ∧ (ymd 2028 1 31).weekday = .monday := by decide

end PD51ZG2
end CPR
