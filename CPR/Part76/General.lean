import CPR.Part76.Main

/-!
# CPR Part 76, Section 5: general provisions (rr 76.17–76.34)

Continuation of `CPR.Part76.Main`; the module
docstring of `Main.lean` has the sources, the rule table for the whole Part
and the list of differences between justice.gov.uk and legislation.gov.uk.
This file holds the closed material procedure proper: hearings, the special
advocate, evidence, closed material, the order of filing, judgments and
reconsideration. Most of these rules are stated in the same terms in
Parts 79, 80, 82 or 88 and are modelled in `CPR.ClosedMaterial`; this file
keeps the rules particular to Part 76 and the worked examples.
-/

namespace CPR
namespace Part76

open Date Part02 ClosedMaterial

/-! ## Section 5: general provisions (rr 76.17–76.34) -/

/-- r 76.18: where control order proceedings must be issued. -/
def issueAddress : String :=
  "Administrative Court Office, Room C315, Royal Courts of Justice, Strand, London, WC2A 2LL"

/-- r 76.19: an application for an anonymity order. -/
structure AnonymityApplication where
  applicant : Applicant
  /-- (2): whether control order proceedings have been commenced. -/
  proceedingsCommenced : Bool
  /-- (3): whether notice is given to the other party. -/
  onNotice : Bool
  deriving DecidableEq, Repr

/-- r 76.19(1)–(3): either the controlled person or the Secretary of State
may apply, at any time, with or without notice. -/
abbrev AnonymityApplication.mayBeMade (_ : AnonymityApplication) : Prop := True

/-! r 76.20 (notification of hearing): `ClosedMaterial.mustNotify` and
`ClosedMaterial.excluded_party_still_notified`, over `ClosedMaterial.Person`. -/

/-- r 76.21(1): proceedings that must be determined at a hearing. -/
inductive HearingKind
  /-- (a) full hearing under s 4(1)(b). -/
  | derogatingFullHearing
  /-- (b) hearing under s 3(2)(c) or (6)(b)/(c) directions. -/
  | nonDerogatingHearing
  /-- (c) s 10 appeal. -/
  | section10Appeal
  /-- (d) appeal to the Court of Appeal. -/
  | courtOfAppealAppeal
  /-- (e) hearing under r 76.29(2). -/
  | objectionHearing
  deriving DecidableEq, Repr

/-- r 76.21(2): circumstances displacing the hearing requirement for
appeals. -/
structure AppealCircumstances where
  /-- (a) appeal withdrawn by the controlled person. -/
  withdrawn : Bool
  /-- (b) the Secretary of State consents to the appeal being allowed. -/
  ssConsents : Bool
  /-- (c) controlled person outside the UK, or notice impracticable ... -/
  outsideUKOrNoticeImpracticable : Bool
  /-- ... and in either case unrepresented. -/
  unrepresented : Bool
  deriving DecidableEq, Repr

def AppealCircumstances.excepted (c : AppealCircumstances) : Bool :=
  c.withdrawn || c.ssConsents || (c.outsideUKOrNoticeImpracticable && c.unrepresented)

/-- r 76.21: whether the proceedings must be determined at a hearing. The
exceptions in r 76.21(2) apply only to appeals ((1)(c) and (d)). -/
def mustBeHeard (k : HearingKind) (c : AppealCircumstances) : Bool :=
  match k with
  | .section10Appeal | .courtOfAppealAppeal => !c.excepted
  | _ => true

/-- A full hearing on a derogating order is always held, whatever the
circumstances. -/
theorem derogating_always_heard (c : AppealCircumstances) :
    mustBeHeard .derogatingFullHearing c = true := rfl

/-- A represented controlled person abroad still gets a hearing of their
appeal unless they withdraw or the Secretary of State consents. -/
theorem represented_abroad_heard (c : AppealCircumstances)
    (hw : c.withdrawn = false) (hs : c.ssConsents = false) (hr : c.unrepresented = false) :
    mustBeHeard .section10Appeal c = true := by
  simp [mustBeHeard, AppealCircumstances.excepted, hw, hs, hr]

/-! r 76.22 (hearings in private): `ClosedMaterial.HearingPrivacy`. -/

/-! ### r 76.23: notice to the Attorney General; special advocate -/

/-- r 76.23(1): the events on which notice must be given. -/
inductive AGTrigger
  /-- (a) application under s 4(1). -/
  | s4Application
  /-- (b) application under s 3(1)(a). -/
  | s3PermissionApplication
  /-- (c) reference under s 3(3). -/
  | s3Reference
  /-- (d) being served with an application, claim or notice of appeal. -/
  | servedWithProceedings
  deriving DecidableEq, Repr

/-- r 76.23(1)–(2): the facts bearing on the Secretary of State's duty to
notify the Attorney General; the duty is
`ClosedMaterial.AGNoticeFacts.mustNotifyAG` (shared with rr 79.18, 80.19 and
88.22, whose paragraph (2) has the same structure; r 76.23(2)(a)(i) reads
"oppose the appeal or application") [QA r76-23-r79-18-r80-19-r88-22]. r 76.23(3): the Attorney
General "may appoint" (a discretion). r 76.23(4):
`ClosedMaterial.mayRequestAppointment`. -/
abbrev AGNotice := AGNoticeFacts AGTrigger

/-- On an application under s 4(1), where the Secretary of State intends to
oppose and to withhold closed material and no special advocate is
appointed, the Attorney General must be notified. -/
example : (AGNoticeFacts.mk AGTrigger.s4Application true true false false).mustNotifyAG = true :=
  rfl

/-! r 76.24 (functions of the special advocate):
`ClosedMaterial.SAFunction.threeLimbList` (no "applications and directions"
limb, unlike rr 79.19, 82.10 and 88.23).

r 76.25 (communicating about the proceedings):
`ClosedMaterial.SACommunication.permitted`, with the theorems
`ClosedMaterial.free_before_service`, `ClosedMaterial.gagged_after_service`
and `ClosedMaterial.lawyer_only_acknowledgment`; r 76.25(6)(a):
`ClosedMaterial.PartyToSA`.

r 76.26 (evidence): (1) `ClosedMaterial.generalPartApplies`; (2)–(4)
`ClosedMaterial.EvidenceForm`; (5)–(5A) `ClosedMaterial.mayAdduceEvidence`
(the special advocate may always adduce evidence, unlike rr 82.12(5) and
88.25(6): `ClosedMaterial.sa_open_hearing_contrast`). -/

/-! ## rr 76.28–76.29: closed material

r 76.28: `ClosedMaterial.ClosedState.mayRely`,
`ClosedMaterial.no_reliance_without_sa`, `ClosedMaterial.ClosedFiling`,
`ClosedMaterial.mayAmendClosed`. r 76.29(1)–(2):
`ClosedMaterial.IssueFacts.mustFixHearing` and
`ClosedMaterial.sa_heard_orally`; (3)
`ClosedMaterial.nonChallengeNoticeInTime` ("within 14 days, or such other
period as the court may direct, after" service); (5)
`ClosedMaterial.mayAttendObjectionHearing`; (6)
`ClosedMaterial.SummaryDirection`; (8)
`ClosedMaterial.permissionToWithhold`. -/

/-- r 76.29(4): the schedule of issues filed before a hearing. -/
structure Schedule where
  itemsInDispute : Bool
  briefReasons : Bool
  proposals : Bool
  filedBeforeHearing : Bool
  deriving DecidableEq, Repr

abbrev Schedule.compliant (s : Schedule) : Prop :=
  s.itemsInDispute = true ∧ s.briefReasons = true ∧ s.proposals = true ∧
    s.filedBeforeHearing = true

/-- r 76.29(7)(b): the directions available at a hearing on notice where the
Secretary of State does not serve material the court has not permitted to
be withheld (or a directed summary). Limb (i) allows only the withdrawal of
the matter; r 80.25(7)(b)(i) and r 88.28(7)(b)(i) add concessions or other
steps. -/
abbrev availableConsequences (m : Material) : List Consequence :=
  ClosedMaterial.availableConsequences false m

/-- Whichever direction is available, the unserved material cannot be used
against the relevant party: either the matter it bears on is withdrawn, or
reliance on it is barred. -/
theorem refused_material_never_used (m : Material) :
    availableConsequences m = [.withdrawMatter] ∨ availableConsequences m = [.noReliance] := by
  unfold availableConsequences ClosedMaterial.availableConsequences
  cases m.mightAssistParty <;> simp

/-- Where the material might help the relevant party, the only direction
available is the withdrawal of the matter it bears on; a direction that the
Secretary of State may not rely on the material is not available. -/
theorem helpful_material_withdraws (m : Material) (h : m.mightAssistParty = true) :
    availableConsequences m = [.withdrawMatter] := by
  simp [availableConsequences, ClosedMaterial.availableConsequences, h]

/-! ## rr 76.30–76.33

r 76.30 (order of filing and service): `ClosedMaterial.FilingStep`,
`ClosedMaterial.servedBySS`, with `ClosedMaterial.closed_only_to_sa`,
`ClosedMaterial.closed_never_to_party` and
`ClosedMaterial.closed_after_party_evidence`. In step (a) the Secretary of
State files "all relevant material" (r 80.26(a) and r 88.29(a): "any relevant
material of which the Secretary of State is aware").

r 76.31 (failure to comply with directions):
`ClosedMaterial.NonCompliance.mayProceedOnMaterial`.

r 76.32 (judgments): `ClosedMaterial.Judgment.lawful`.

r 76.33(3), (6) (reconsideration within 5 days; no service on the relevant
party before then): `ClosedMaterial.reconsiderationInTime`,
`ClosedMaterial.courtMayServeParty`, `ClosedMaterial.no_service_in_window`,
`ClosedMaterial.courtMayServe_late`; r 76.33(4):
`ClosedMaterial.ReconsiderationService`. -/

/-- r 76.33(5): r 76.29, except (6) and (7), applies to the application if a
special advocate has been appointed. -/
def r76_29ParagraphApplies (saAppointed : Bool) (para : Nat) : Bool :=
  saAppointed && para != 6 && para != 7

/-! r 76.34 (supply of court documents): `ClosedMaterial.part5RuleApplies`. -/

/-! ## Worked examples with real dates -/

section Examples

/-- r 76.33: notice is served on the Secretary of State on Friday 4 December
2026. The weekend does not count (r 2.8(4)), so the last day to apply is
Friday 11 December and the court may serve the relevant party from Saturday
12 December. -/
example : (ymd 2026 12 4).weekday = .friday := by decide
example : reconsiderationInTime ew (ymd 2026 12 4) (ymd 2026 12 11) := by decide
example : ¬ reconsiderationInTime ew (ymd 2026 12 4) (ymd 2026 12 12) := by decide
example : ¬ courtMayServeParty ew (ymd 2026 12 4) (ymd 2026 12 11) := by decide
example : courtMayServeParty ew (ymd 2026 12 4) (ymd 2026 12 12) := by decide

/-- Notice is served on Monday 21 December 2026, before Christmas. Christmas Day
(Friday) and the substitute Boxing Day bank holiday (Monday 28th) do not
count, so the window runs to Wednesday 30 December. -/
example : reconsiderationInTime ew (ymd 2026 12 21) (ymd 2026 12 30) := by decide
example : courtMayServeParty ew (ymd 2026 12 21) (ymd 2026 12 31) := by decide

end Examples

end Part76
end CPR
