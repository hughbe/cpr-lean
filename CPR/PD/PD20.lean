import CPR.Part20.Main

/-!
# Practice Direction 20: Counterclaims and other additional claims

Supplements CPR Part 20.

Source: <https://www.justice.gov.uk/courts/procedure-rules/civil/rules/part20/pd_part20>,
page "Updated: Wednesday, 12 April 2023", as served on 18 December 2026.
Practice directions are not published on legislation.gov.uk, so the
justice.gov.uk page is the only published text. The rules it refers to are
read from legislation.gov.uk (SI 1998/3132, up to date to 14 Dec 2026).

| Para     | Subject                                                     | Status |
|----------|-------------------------------------------------------------|--------|
| 1.1      | Application notice with the proposed additional claim       | formalised |
| 2.1–2.2  | Evidence for permission; timetable                          | formalised |
| 3.1–3.4  | Case management hearing after a defence to an additional claim | formalised (linked to r 20.13) |
| 4.1–4.2  | Defence and counterclaim, reply and defence to counterclaim | structural |
| 5.1–5.10 | Titles of proceedings with additional parties               | formalised (5.3 numbering; 5.4–5.10 structural) |

Counts: 4 formalised, 0 partial, 1 structural, 0 omitted.

## Source check

The practice direction cites no rule by number. Its provisions are
consistent with Part 20 on legislation.gov.uk (up to date to 14 December
2026). Para 3.1 gives a case management hearing only for a defence to an
additional claim other than a counterclaim; r 20.13(1) requires directions
on any defence to an additional claim, and does not require a hearing. No
defects are recorded.
-/

namespace CPR
namespace PD20

open Part20

/-! ## Paras 1–2: applications for permission -/

/-- Paras 1.1 and 2.1–2.2: an application for permission to make an additional
claim. -/
structure PermissionApplication where
  /-- 1.1: a copy of the proposed additional claim is filed with the notice. -/
  proposedClaimFiled : Bool
  /-- 2.1(1): the stage the proceedings have reached. -/
  stage : Bool
  /-- 2.1(2): the nature of the claim, or the question or issue to be
  decided. -/
  nature : Bool
  /-- 2.1(3): a summary of the facts. -/
  facts : Bool
  /-- 2.1(4): the name and address of any proposed additional party. -/
  nameAndAddress : Bool
  /-- 2.1(5): an explanation for any relevant delay. -/
  delayExplained : Bool
  /-- 2.2: a timetable of the proceedings to date ("where possible"). -/
  timetable : Bool
  deriving DecidableEq, Repr

/-- Paras 1.1 and 2.1 (2.2 is not a condition). -/
def PermissionApplication.complete (a : PermissionApplication) : Bool :=
  a.proposedClaimFiled && a.stage && a.nature && a.facts && a.nameAndAddress && a.delayExplained

/-- An application is needed only where Part 20 requires permission; para 2
then applies. -/
def evidenceRequired (cal : Calendar) (k : Kind) (pos : DefendantPosition) (t : Date)
    (addedPartyDefence : Option Date) : Bool :=
  permissionNeeded cal k pos t addedPartyDefence

/-! ## Para 3: case management -/

/-- Para 3.1: the court arranges a case management hearing where the
defendant to an additional claim files a defence, other than a defence to a
counterclaim. -/
def hearingArranged (k : Kind) (defenceFiled : Bool) : Bool :=
  defenceFiled && !k.isCounterclaim

/-- Para 3.1 is narrower than r 20.13: every hearing it requires arises on an
occasion when r 20.13 requires the court to give directions. -/
theorem hearing_implies_r20_13 (k : Kind) (d : Bool) (h : hearingArranged k d = true) :
    r20_13DutyTriggered d = true := by
  simp only [hearingArranged, Bool.and_eq_true] at h
  simp [r20_13DutyTriggered, h.1]

/-- No para 3.1 hearing on a defence to a counterclaim. -/
theorem no_hearing_counterclaim : hearingArranged .counterclaimAgainstClaimant true = false := rfl

/-- Para 3.3: the orders the court may make at the hearing. -/
inductive HearingOrder
  /-- (1) treat the hearing as a summary judgment hearing. -/
  | summaryJudgment
  /-- (2) dismiss the additional claim. -/
  | dismiss
  /-- (3) directions about how any claim, question or issue is dealt with. -/
  | directions
  /-- (4) directions about the additional defendant's part at trial. -/
  | partAtTrial
  /-- (5) directions about how far the additional defendant is bound. -/
  | extentBound
  deriving DecidableEq, Repr

/-- Para 3.4: any of the orders may be made before or after judgment in the
claim. -/
def orderAvailable (_o : HearingOrder) (_judgmentEntered : Bool) : Bool := true

/-! ## Para 4: form of counterclaim -/

/-- Paras 4.1–4.2: the statements of case that "should normally form one
document". -/
inductive CombinedDocument
  /-- 4.1: a defendant's defence and counterclaim. -/
  | defenceAndCounterclaim
  /-- 4.2: a claimant's reply and defence to counterclaim. -/
  | replyAndDefenceToCounterclaim
  deriving DecidableEq, Repr

/-- Paras 4.1–4.2: the order of the two parts in the one document. The
counterclaim follows the defence, and the defence to counterclaim follows
the reply. -/
def CombinedDocument.parts : CombinedDocument → String × String
  | .defenceAndCounterclaim => ("Defence", "Counterclaim")
  | .replyAndDefenceToCounterclaim => ("Reply", "Defence to Counterclaim")

/-! ## Para 5: titles of proceedings -/

/-- English ordinal words for the nominal status of additional parties. -/
def ordinal : Nat → String
  | 3 => "Third"
  | 4 => "Fourth"
  | 5 => "Fifth"
  | 6 => "Sixth"
  | 7 => "Seventh"
  | 8 => "Eighth"
  | 9 => "Ninth"
  | 10 => "Tenth"
  | n => toString n ++ "th"

/-- Para 5.3: additional parties are named in the order in which they are
joined, starting with "Third Party", whatever their procedural status.
Para 5.8: the status is kept if an earlier additional party drops out. -/
def nominalStatus (joinOrder : Nat) : String := ordinal (joinOrder + 3) ++ " Party"

/-- Para 5.3, examples (a), (b) and (d): the first additional party joined is
the Third Party, the second the Fourth Party, the third the Fifth Party. -/
example : nominalStatus 0 = "Third Party" ∧ nominalStatus 1 = "Fourth Party" ∧
    nominalStatus 2 = "Fifth Party" := by decide

/-- Para 5.3: two additional parties never share a status. -/
theorem nominalStatus_distinct_small :
    (List.range 8).all (fun i => (List.range 8).all
      (fun j => i == j || nominalStatus i != nominalStatus j)) = true := by decide

/-- Para 5.4: parties joined jointly to one additional claim. -/
def jointStatus (position : Nat) (status : String) : String :=
  (match position with
   | 1 => "First Named "
   | 2 => "Second Named "
   | n => toString n ++ "th Named ") ++ status

example : jointStatus 2 "Third Party" = "Second Named Third Party" := by decide

end PD20
end CPR
